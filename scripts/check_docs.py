"""Dependency-free documentation hygiene checks; see CONTRIBUTING.md for limits."""
from pathlib import Path
from urllib.parse import unquote, urlsplit
import re
import sys

ROOT = Path(__file__).resolve().parents[1]

def check(root):
    errors = []
    files = sorted(root.rglob('*.md'))
    for path in files:
        if '.git' in path.parts:
            continue
        text = path.read_text(encoding='utf-8')
        label = path.relative_to(root)
        if not text.endswith('\n'):
            errors.append(f'{label}: missing final newline')
        # Only inspect rendered prose; code examples can contain illustrative paths.
        body = re.sub(r'(?ms)^(`{3,}|~{3,}).*?^\1\s*$', '', text)
        if not re.search(r'^#\s+\S', body, re.M):
            errors.append(f'{label}: missing level-one heading')
        if re.search(r'^(<<<<<<< |=======$|>>>>>>> )', body, re.M):
            errors.append(f'{label}: unresolved merge conflict')
        for match in re.finditer(r'!?\[[^\]\n]*\]\(([^\s)]+)(?:\s+"[^"\n]*")?\)', body):
            target = match.group(1).strip('<>')
            parts = urlsplit(target)
            if parts.scheme or parts.netloc or not parts.path:
                continue
            relative = unquote(parts.path)
            destination = (root / relative.lstrip('/') if relative.startswith('/') else path.parent / relative).resolve()
            if not destination.is_relative_to(root.resolve()):
                errors.append(f'{label}: link escapes repository: {target}')
            elif not destination.exists():
                errors.append(f'{label}: missing link target: {target}')
    errors.extend(check_portfolio(root))
    return files, errors

LAB_SECTIONS = [
    'Outcome', 'Business problem', 'Environment and decisions', 'Work performed',
    'Validation results', 'Troubleshooting and lessons', 'Cleanup and costs',
    'Evidence and limits',
]

def check_portfolio(root):
    errors = []
    main = (root / 'README.md').read_text(encoding='utf-8')
    badge = re.search(r'Labs_validated-(\d+)_of_(\d+)', main)
    if not badge:
        return ['README.md: missing validated-lab count badge']
    completed, total = map(int, badge.groups())
    if not 0 <= completed <= total or total < 1:
        return ['README.md: validated count must be between zero and the series total']
    lab_paths = {}
    for path in sorted((root / 'labs').glob('lab-*/README.md')):
        match = re.match(r'lab-(\d{2})-', path.parent.name)
        if not match:
            errors.append(f'{path.relative_to(root)}: invalid numbered lab folder')
            continue
        number = int(match[1])
        if number in lab_paths:
            errors.append(f'Lab {number:02}: duplicate lab folders')
        lab_paths[number] = path
    if sorted(lab_paths) != list(range(1, total + 1)):
        errors.append('labs: numbered folders must cover the complete declared series')

    def expected_footer(number):
        parts = []
        if number > 1 and number - 1 in lab_paths:
            parts.append(f'[← Lab {number-1:02}](../{lab_paths[number-1].parent.name}/README.md)')
        parts.append('[All labs](../../docs/progress.md)')
        if number < total and number + 1 in lab_paths:
            parts.append(f'[Lab {number+1:02} →](../{lab_paths[number+1].parent.name}/README.md)')
        return ' · '.join(parts)
    # A partial lab can sit between validated labs; use explicit index membership.
    rows = re.findall(r'^\| \[([0-9]{2}) —', main, re.M)
    validated = [int(number) for number in rows]
    if len(validated) != completed:
        errors.append('README.md: validated index count differs from badge')
    if validated != sorted(set(validated)) or any(not 1 <= n <= total for n in validated):
        errors.append('README.md: validated index must list unique lab numbers in order, within the series')
    for number in sorted(set(n for n in validated if 1 <= n <= total)):
        matches = sorted((root / 'labs').glob(f'lab-{number:02}-*/README.md'))
        if len(matches) != 1:
            errors.append(f'Lab {number:02}: expected one results README')
            continue
        path = matches[0]
        text = path.read_text(encoding='utf-8')
        body = re.sub(r'(?ms)^(`{3,}|~{3,}).*?^\1\s*$', '', text)
        label = path.relative_to(root)
        if not text.startswith(f'# Lab {number:02} — '):
            errors.append(f'{label}: missing numbered result title')
        representative = re.findall(r'!\[[^\]]*\]\((screenshots/[^)]+)\)', body)
        if len(representative) != 1:
            errors.append(f'{label}: expected exactly one representative screenshot')
        if text.rstrip().splitlines()[-1] != expected_footer(number):
            errors.append(f'{label}: inconsistent previous/next navigation')
        if re.findall(r'^## (.+)$', body, re.M) != LAB_SECTIONS:
            errors.append(f'{label}: completed-lab section order differs from template')
        for expected in ['Exam-AZ--104-0078D4', 'Status-Validated-2E7D32',
                         '[Portfolio](../../README.md)',
                         '[All labs](../../docs/progress.md)',
                         '[Evidence gallery](screenshots/README.md)',
                         '[Cost ledger](../../docs/cost-ledger.md)']:
            if expected not in text:
                errors.append(f'{label}: missing standard badge or navigation: {expected}')
        previous = 0
        for line in body.splitlines():
            heading = re.match(r'^(#{1,6}) ', line)
            if heading:
                level = len(heading[1])
                if level > previous + 1:
                    errors.append(f'{label}: skipped heading level: {line}')
                previous = level
        lines = body.splitlines()
        for index, line in enumerate(lines):
            if not re.match(r'^\|[ :|-]+\|$', line):
                continue
            if index == 0 or not lines[index-1].startswith('|'):
                errors.append(f'{label}: table separator has no header')
                continue
            count = len(re.split(r'(?<!\\)\|', lines[index-1]))
            for row in lines[index:]:
                if not row.startswith('|'):
                    break
                if len(re.split(r'(?<!\\)\|', row)) != count:
                    errors.append(f'{label}: inconsistent table columns: {row}')
        gallery = path.parent / 'screenshots/README.md'
        if not gallery.exists():
            errors.append(f'{label}: missing evidence gallery')
            continue
        images = sorted(p.name for p in gallery.parent.iterdir()
                        if p.suffix.lower() in {'.png', '.jpg', '.jpeg', '.webp'})
        content = gallery.read_text(encoding='utf-8')
        if not content.startswith(f'# Lab {number:02} — Evidence gallery\n'):
            errors.append(f'{gallery.relative_to(root)}: inconsistent gallery title')
        if f'**Published evidence:** {len(images)} screenshots' not in text:
            errors.append(f'{label}: published evidence count differs from files')
        for link in ['[Lab results](../README.md)', '[Portfolio](../../../README.md)',
                     '[All labs](../../../docs/progress.md)',
                     '[Cost ledger](../../../docs/cost-ledger.md)']:
            if link not in content:
                errors.append(f'{gallery.relative_to(root)}: missing review navigation')
        if '## Screenshot index\n' not in content:
            errors.append(f'{gallery.relative_to(root)}: missing screenshot index')
            index_text = ''
        else:
            index_text = content.split('## Screenshot index\n', 1)[1].split('\n## ', 1)[0]
        if f'**{len(images)} published screenshots.**' not in content:
            errors.append(f'{gallery.relative_to(root)}: screenshot count differs from files')
        for name in images:
            if f']({name})' not in content:
                errors.append(f'{gallery.relative_to(root)}: unindexed image: {name}')
            if f']({name})' not in index_text:
                errors.append(f'{gallery.relative_to(root)}: image missing from quick index: {name}')
    main = (root / 'README.md').read_text(encoding='utf-8')
    if f'{completed} of {total} labs validated' not in main:
        errors.append('README.md: completed count is inconsistent')
    progress = (root / 'docs/progress.md').read_text(encoding='utf-8')
    if f'{completed}/{total} labs validated' not in progress:
        errors.append('docs/progress.md: completed count is inconsistent')
    progress_rows = re.findall(r'^\| ([0-9]{2}) \| .* \| (Validated[^|]*) \|$', progress, re.M)
    if [int(number) for number, status in progress_rows] != validated:
        errors.append('docs/progress.md: validated lab numbers differ from main index')
    all_progress = re.findall(r'^\| ([0-9]{2}) \| \[[^\n]+?\]\([^\n]+?\) \| ([^|]+) \|$', progress, re.M)
    if [int(n) for n, status in all_progress] != list(range(1, total + 1)):
        errors.append('docs/progress.md: index must cover each series lab once in order')
    pending_rows = re.findall(r'^\| ([0-9]{2}) \| \[[^\n]+?\]\([^\n]+?\) \| [^|]+ \| (Planned|In progress|Needs repeat|Design-only) \|$', main, re.M)
    pending = [(int(n), status) for n, status in pending_rows]
    expected_pending = [n for n in range(1, total + 1) if n not in validated]
    if [n for n, status in pending] != expected_pending:
        errors.append('README.md: continuation index must list every nonvalidated lab once in order')
    progress_status = {int(n): status for n, status in all_progress}
    roadmap_path = root / 'docs/continuation-roadmap.md'
    roadmap = roadmap_path.read_text(encoding='utf-8') if roadmap_path.exists() else ''
    roadmap_rows = re.findall(r'^\| ([0-9]{2}) \| \[[^\n]+?\]\([^\n]+?\) \| [^|]+ \| [^|]+ \| ([^|]+) \|$', roadmap, re.M)
    roadmap_status = {int(n): status for n, status in roadmap_rows}
    if len(roadmap_rows) != len(roadmap_status):
        errors.append('docs/continuation-roadmap.md: duplicate lab rows')
    for n, status in pending:
        if progress_status.get(n) != status or roadmap_status.get(n) != status:
            errors.append(f'Lab {n:02}: pending status differs across main, progress and roadmap')
        if n not in lab_paths:
            continue
        path = lab_paths[n]
        text = path.read_text(encoding='utf-8')
        label = path.relative_to(root)
        if not text.startswith(f'# Lab {n:02} — '):
            errors.append(f'{label}: missing numbered planned title')
        badge_status = status.replace(' ', '_')
        for expected in ['Exam-AZ--104-0078D4', f'Status-{badge_status}-',
                         f'**Status: {status}.', '[Portfolio](../../README.md)',
                         '[All labs](../../docs/progress.md)',
                         '[Continuation roadmap](../../docs/continuation-roadmap.md)',
                         '[Cost ledger](../../docs/cost-ledger.md)']:
            if expected not in text:
                errors.append(f'{label}: missing pending status or navigation: {expected}')
        if 'Status-Validated-' in text or '**Published evidence:**' in text:
            errors.append(f'{label}: pending task card claims validated evidence')
        for section in ['MRTG request', 'Prerequisites', 'Tasks', 'Controlled fault',
                        'Completion evidence', 'Knowledge check', 'Cleanup and cost',
                        'Official implementation companions', 'Execution record']:
            if f'## {section}\n' not in text:
                errors.append(f'{label}: missing task-card section: {section}')
        if text.rstrip().splitlines()[-1] != expected_footer(n):
            errors.append(f'{label}: inconsistent previous/next navigation')
    for n, status in roadmap_status.items():
        if n not in progress_status or not progress_status[n].startswith(status):
            errors.append(f'Lab {n:02}: roadmap status differs from progress')
    return errors

if __name__ == '__main__':
    files, errors = check(ROOT)
    for error in errors:
        print(error)
    print(f'Checked {len(files)} Markdown files; {len(errors)} issue(s).')
    sys.exit(bool(errors))

