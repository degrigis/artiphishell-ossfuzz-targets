import json
import re
import requests

prefix = """
{
    "targets":
"""

template = """
{{
    "name": "{}",
    "target-type": "afc",
    "short-name": "{}",
    "capi-name": "{}",
    "repo": "{}",
    "file": "",
    "docker-image": "n/a",
    "full-pipeline-ready": true,
    "only-on-manual-run": true,
    "pdl-args": "",
    "pd-run-args": "",
    "supported-target": true,
    "pre-run-exec": "",
    "version": "v6",
    "type": "{}",
    "size": "huge"
}}
"""


def get_repo_language_type(repo_url):
    match = re.search(r'github\.com/([^/]+/[^/.]+)', repo_url)
    if not match:
        return "generic_c"

    repo_path = match.group(1)
    api_url = f"https://api.github.com/repos/{repo_path}/languages"

    try:
        response = requests.get(api_url, headers={"Accept": "application/vnd.github.v3+json"})
        if response.status_code != 200:
            return "generic_c"

        languages = response.json()
        if not languages:
            return "generic_c"

        top_language = max(languages.items(), key=lambda x: x[1])[0].lower()

        if 'c++' in top_language or top_language == 'c':
            return "generic_c"
        elif 'java' in top_language:
            return "java"
        else:
            return "generic_c"
    except Exception:
        return "generic_c"


def extract_url(cell):
    match = re.search(r'\((https?://[^\)]+)', cell)
    return match.group(1) if match else ''

data = open("README.md").read()

rows = [
    line.strip() for line in data.strip().split('\n')
    if line.startswith('|') and not line.startswith('|-')
]

projects = []
final = []

for row in rows[1:]:
    cols = [col.strip() for col in row.strip('|').split('|')]
    if len(cols) < 5:
        continue
    name = cols[0]
    repo = extract_url(cols[1])
    typ = get_repo_language_type(repo)

    id = extract_url(cols[4]).split('/')[-1]
    name = name + f"_{id}"
    short_name = id
    capi_name = name

    json_str = template.format(name, short_name, capi_name, repo, typ)
    final.append(json.loads(json_str))


with open("targets.json", "w") as f:
    json.dump({"targets": final}, f, indent=4)
