#!/usr/bin/env python3
"""フォーカス中のウィンドウに aerospace.toml の on-window-detected ルールを再適用する"""

import json
import re
import subprocess
import sys

AEROSPACE = "/etc/profiles/per-user/yangt/bin/aerospace"
TOML = "/Users/yangt/.config/aerospace/aerospace.toml"


def get_focused_window():
    result = subprocess.run(
        [
            AEROSPACE,
            "list-windows",
            "--focused",
            "--json",
            "--format",
            "%{app-bundle-id} %{app-name}",
        ],
        capture_output=True,
        text=True,
    )
    print(result.stdout)
    windows = json.loads(result.stdout)
    if not windows:
        return None, None
    w = windows[0]
    return w.get("app-bundle-id", ""), w.get("app-name", "")


def find_target_workspace(app_id, app_name):
    with open(TOML) as f:
        content = f.read()

    for block in content.split("[[on-window-detected]]")[1:]:
        block = re.split(r"\n\s*\[", block)[0]

        if "if.workspace" in block:
            continue

        ws_match = re.search(r"move-node-to-workspace\s+'?(\w+)'?", block)
        if not ws_match:
            continue
        target = ws_match.group(1)

        id_match = re.search(r"if\.app-id\s*=\s*['\"]([^'\"]+)['\"]", block)
        if id_match and id_match.group(1) == app_id:
            return target

        name_match = re.search(
            r"if\.app-name-regex-substring\s*=\s*['\"]([^'\"]+)['\"]", block
        )
        if name_match and re.search(name_match.group(1), app_name):
            return target

    return None


def main():
    app_id, app_name = get_focused_window()
    print(app_id, app_name)
    if not app_id and not app_name:
        sys.exit(0)

    target = find_target_workspace(app_id, app_name)
    if target:
        subprocess.run([AEROSPACE, "move-node-to-workspace", target])


if __name__ == "__main__":
    main()
