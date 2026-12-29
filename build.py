"""Build the player ZIP from a release allowlist, with deterministic metadata."""
from hashlib import sha256
from pathlib import Path
import zipfile

ROOT = Path(__file__).resolve().parent
VERSION = "0.1.0"
MOD = "SilverhandPersonality"
CET = f"bin/x64/plugins/cyber_engine_tweaks/mods/{MOD}/init.lua"
FILES = {CET: "src/init.lua", f"r6/scripts/{MOD}.reds": f"src/{MOD}.reds",
         f"{MOD}/README.md": "README.md", f"{MOD}/Credits.md": "Credits.md",
         f"{MOD}/CHANGELOG.md": "CHANGELOG.md"}


def build(directory=ROOT / "dist"):
    directory.mkdir(exist_ok=True, parents=True)
    path = directory / f"Johnny-Takes-the-Wheel-{VERSION}.zip"
    if f'version="{VERSION}"' not in (ROOT / FILES[CET]).read_text(encoding="utf-8"):
        raise ValueError("CET and build versions differ")
    with zipfile.ZipFile(path, "w") as package:
        for dst, src in sorted(FILES.items()):
            info = zipfile.ZipInfo(dst)
            info.create_system = 3
            info.external_attr = 0o100644 << 16
            package.writestr(info, (ROOT / src).read_bytes(), zipfile.ZIP_DEFLATED)
    digest = sha256(path.read_bytes()).hexdigest()
    path.with_suffix(".zip.sha256").write_bytes(f"{digest}  {path.name}\n".encode("ascii"))
    return path


if __name__ == "__main__":
    print(build())
