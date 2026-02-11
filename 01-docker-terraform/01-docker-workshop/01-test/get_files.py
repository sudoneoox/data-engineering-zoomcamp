from pathlib import Path


current_dir = Path.cwd()
script_path = Path(__file__).name


print(f"Files in {current_dir}")


for fp in current_dir.iterdir():
    if fp.name == script_path:
        continue

    print(f" - {fp.name}")

    if fp.is_file():
        content = fp.read_text(encoding="utf-8")
        print(f"    Content: {content}")
