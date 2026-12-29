"""Run the actual packaged CET script against a Lua 5.4 game stub."""
import ctypes as c
import ctypes.util
import hashlib
from pathlib import Path
import re
import tempfile
import zipfile
import build


def lua_test(source):
    # CET uses LuaJIT's ULL suffix. All current dialogue IDs fit signed 64 bits.
    ids = re.findall(rb"(0x[0-9a-f]+)ULL", source)
    assert len(set(ids)) == len(ids) == 22 and max(int(x, 16) for x in ids) < 2**63
    player = re.sub(rb"(0x[0-9a-f]+)ULL", rb"\1", source)
    code = b"local function loadMod()\n" + player + b"\nend\n" + (build.ROOT / "tests/runtime.lua").read_bytes()
    name = ctypes.util.find_library("lua5.4")
    if not name:
        raise RuntimeError("Tests need liblua5.4")
    lib = c.CDLL(name)
    lib.luaL_newstate.restype = c.c_void_p
    lib.lua_tolstring.restype = c.c_char_p
    state = c.c_void_p(lib.luaL_newstate())
    try:
        lib.luaL_openlibs(state)
        if lib.luaL_loadstring(state, code) or lib.lua_pcallk(state, 0, 0, 0, 0, None):
            raise SystemExit(lib.lua_tolstring(state, -1, None).decode())
    finally:
        lib.lua_close(state)


with tempfile.TemporaryDirectory() as tmp:
    path = build.build(Path(tmp))
    first = path.read_bytes()
    assert build.build(Path(tmp)).read_bytes() == first
    assert path.with_suffix(".zip.sha256").read_text().split()[0] == hashlib.sha256(first).hexdigest()
    with zipfile.ZipFile(path) as package:
        assert len(package.namelist()) == 5 and set(package.namelist()) == set(build.FILES)
        assert package.testzip() is None
        for entry, src in build.FILES.items():
            assert package.read(entry) == (build.ROOT / src).read_bytes()
        lua_test(package.read(build.CET))
print("Reproducible package, checksum, release files and 22 unique dialogue IDs passed")
