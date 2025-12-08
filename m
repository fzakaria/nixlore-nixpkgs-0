From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: 5.8.4 -> 5.9.1
Date: Mon, 08 Dec 2025 15:19:31 +0000
Message-ID: <468783.c3627435457@nixpkgs.nixlore.dev>
In-Reply-To: <468783@nixpkgs.nixlore.dev>
References: <468783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468783#issuecomment-3627435457
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468783`
Commit: `323f1945040c1a75900e16cbe529ba32902cf6ef`

---
### `x86_64-linux`

  :white_check_mark: 44 packages built:

- apfelgrid
- applgrid
- gfal2
- gfal2-util (python313Packages.gfal2-util)
- gfal2-util.dist (python313Packages.gfal2-util.dist)
- hepmc3
- herwig
- ns-3
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- python312Packages.hepmc3
- python312Packages.rivet
- python312Packages.root
- rucio (python312Packages.rucio)
- rucio.dist (python312Packages.rucio.dist)
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
- python313Packages.fsspec-xrootd
- python313Packages.fsspec-xrootd.dist
- python313Packages.gfal2-python
- python313Packages.gfal2-python.dist
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.root
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- python313Packages.xrootd
- python313Packages.xrootd.dist
- root
- root.debug
- thepeg
- xfitter
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- apfelgrid
- applgrid
- xfitter

  :white_check_mark: 39 packages built:

- gfal2
- gfal2-util (python313Packages.gfal2-util)
- gfal2-util.dist (python313Packages.gfal2-util.dist)
- hepmc3
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- python312Packages.hepmc3
- python312Packages.rivet
- python312Packages.root
- rucio (python312Packages.rucio)
- rucio.dist (python312Packages.rucio.dist)
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
- python313Packages.fsspec-xrootd
- python313Packages.fsspec-xrootd.dist
- python313Packages.gfal2-python
- python313Packages.gfal2-python.dist
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.root
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- python313Packages.xrootd
- python313Packages.xrootd.dist
- root
- root.debug
- thepeg
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python312Packages.root
- python313Packages.root

  :white_check_mark: 39 packages built:

- apfelgrid
- applgrid
- gfal2
- gfal2-util (python313Packages.gfal2-util)
- gfal2-util.dist (python313Packages.gfal2-util.dist)
- hepmc3
- ns-3
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- python312Packages.hepmc3
- python312Packages.rivet
- rucio (python312Packages.rucio)
- rucio.dist (python312Packages.rucio.dist)
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
- python313Packages.fsspec-xrootd
- python313Packages.fsspec-xrootd.dist
- python313Packages.gfal2-python
- python313Packages.gfal2-python.dist
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- python313Packages.xrootd
- python313Packages.xrootd.dist
- root
- xfitter
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python312Packages.root
- python313Packages.root

  :white_check_mark: 38 packages built:

- apfelgrid
- applgrid
- gfal2
- gfal2-util (python313Packages.gfal2-util)
- gfal2-util.dist (python313Packages.gfal2-util.dist)
- hepmc3
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- python312Packages.hepmc3
- python312Packages.rivet
- rucio (python312Packages.rucio)
- rucio.dist (python312Packages.rucio.dist)
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
- python313Packages.fsspec-xrootd
- python313Packages.fsspec-xrootd.dist
- python313Packages.gfal2-python
- python313Packages.gfal2-python.dist
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- python313Packages.xrootd
- python313Packages.xrootd.dist
- root
- xfitter
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root

---

Error logs: `aarch64-linux`

applgrid
<pre>config.status: creating bin/Makefile
config.status: creating bin/applgrid-config
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating amconfig.h
config.status: executing depfiles commands
config.status: executing libtool commands
Running phase: buildPhase
build flags: SHELL=/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/bash
make  all-recursive
make[1]: Entering directory &#x27;/build/applgrid-1.6.27&#x27;
Making all in src
make[2]: Entering directory &#x27;/build/applgrid-1.6.27/src&#x27;
g++ -DHAVE_CONFIG_H -I. -I..     -O3 -DDATADIR=\&quot;/nix/store/yf560rm996mdlwlrrl8dxz8v7xp7dpxk-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC  -I. -I.. -I.  -pthread -std=c++17 -fsigned-char -fsized-deallocation -I/nix/store/78km4wvqdw23zqn1771wwbscdgjm847w-root-6.38.00/include  -I/nix/store/9zrmhdvxhyv10qy3j29r7fsiymvk44x1-hoppet-1.2.0/include -fPIC  -I/opt/local/include -g -O2  -m64  -c -o applgrid_combine-combine.o `test -f &#x27;combine.cxx&#x27; || echo &#x27;./&#x27;`combine.cxx
g++: error: unrecognized command-line option &#x27;-m64&#x27;
make[2]: *** [Makefile:686: applgrid_combine-combine.o] Error 1
make[2]: Leaving directory &#x27;/build/applgrid-1.6.27/src&#x27;
make[1]: *** [Makefile:482: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/applgrid-1.6.27&#x27;
make: *** [Makefile:372: all] Error 2</pre>

---

Error logs: `x86_64-darwin`

python312Packages.root
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/wyrmwwl1f3q9yxys8kswfs26ai83ljfa-python3.12-root-6.38.00/lib/python3.12/site-packages/ROOT/__init__.py&quot;, line 20, in &lt;module&gt;
    import cppyy
  File &quot;/nix/store/wyrmwwl1f3q9yxys8kswfs26ai83ljfa-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/__init__.py&quot;, line 74, in &lt;module&gt;
    from ._cpython_cppyy import *
  File &quot;/nix/store/wyrmwwl1f3q9yxys8kswfs26ai83ljfa-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/_cpython_cppyy.py&quot;, line 35, in &lt;module&gt;
    import cppyy.libcppyy as _backend
ImportError: dlopen(/nix/store/wyrmwwl1f3q9yxys8kswfs26ai83ljfa-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/libcppyy.so, 0x0002): Library not loaded: @rpath/libCPyCppyy.so
  Referenced from: &lt;6772E52E-D618-3993-B740-66F0347EF21A&gt; /nix/store/7z2xiiqrxhhx57wrn23wi5w0hdkq9c5w-root-6.38.00/lib/cppyy/libcppyy.so
  Reason: tried: &#x27;/nix/var/nix/builds/nix-18202-2030118908/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-18202-2030118908/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file)</pre>

python313Packages.root
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/59dy0dpjxw0w9qlaizbi2kv4a107ggxq-python3.13-root-6.38.00/lib/python3.13/site-packages/ROOT/__init__.py&quot;, line 20, in &lt;module&gt;
    import cppyy
  File &quot;/nix/store/59dy0dpjxw0w9qlaizbi2kv4a107ggxq-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/__init__.py&quot;, line 74, in &lt;module&gt;
    from ._cpython_cppyy import *
  File &quot;/nix/store/59dy0dpjxw0w9qlaizbi2kv4a107ggxq-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/_cpython_cppyy.py&quot;, line 35, in &lt;module&gt;
    import cppyy.libcppyy as _backend
ImportError: dlopen(/nix/store/59dy0dpjxw0w9qlaizbi2kv4a107ggxq-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/libcppyy.so, 0x0002): Library not loaded: @rpath/libCPyCppyy.so
  Referenced from: &lt;E4D71662-1D2C-3D36-8304-09BD31B0C792&gt; /nix/store/fzg62hw6yk9v2ycpzyzi6xncv8dzf39p-root-6.38.00/lib/cppyy/libcppyy.so
  Reason: tried: &#x27;/nix/var/nix/builds/nix-93420-3691058750/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-93420-3691058750/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file)</pre>

---

Error logs: `aarch64-darwin`

python312Packages.root
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/y2ih0403s0ifz385gvr3bs8lqr1024fb-python3.12-root-6.38.00/lib/python3.12/site-packages/ROOT/__init__.py&quot;, line 20, in &lt;module&gt;
    import cppyy
  File &quot;/nix/store/y2ih0403s0ifz385gvr3bs8lqr1024fb-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/__init__.py&quot;, line 74, in &lt;module&gt;
    from ._cpython_cppyy import *
  File &quot;/nix/store/y2ih0403s0ifz385gvr3bs8lqr1024fb-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/_cpython_cppyy.py&quot;, line 35, in &lt;module&gt;
    import cppyy.libcppyy as _backend
ImportError: dlopen(/nix/store/y2ih0403s0ifz385gvr3bs8lqr1024fb-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/libcppyy.so, 0x0002): Library not loaded: @rpath/libCPyCppyy.so
  Referenced from: &lt;9C402FCD-81E5-354A-A130-68E7ABD9ABAA&gt; /nix/store/mbxxnm5f7kk61mnlha7lm82j6d2k0xq7-root-6.38.00/lib/cppyy/libcppyy.so
  Reason: tried: &#x27;/nix/var/nix/builds/nix-69357-2136711588/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-69357-2136711588/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file)</pre>

python313Packages.root
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/0izzk1zwsr61k5jaj6yjcymqqd1gzcj0-python3.13-root-6.38.00/lib/python3.13/site-packages/ROOT/__init__.py&quot;, line 20, in &lt;module&gt;
    import cppyy
  File &quot;/nix/store/0izzk1zwsr61k5jaj6yjcymqqd1gzcj0-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/__init__.py&quot;, line 74, in &lt;module&gt;
    from ._cpython_cppyy import *
  File &quot;/nix/store/0izzk1zwsr61k5jaj6yjcymqqd1gzcj0-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/_cpython_cppyy.py&quot;, line 35, in &lt;module&gt;
    import cppyy.libcppyy as _backend
ImportError: dlopen(/nix/store/0izzk1zwsr61k5jaj6yjcymqqd1gzcj0-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/libcppyy.so, 0x0002): Library not loaded: @rpath/libCPyCppyy.so
  Referenced from: &lt;E77C4CCD-67E4-3CF6-AEF9-0699767EE4C3&gt; /nix/store/g5rhnpadjdsxr1caq0fd4g8ff8vq9vwc-root-6.38.00/lib/cppyy/libcppyy.so
  Reason: tried: &#x27;/nix/var/nix/builds/nix-71570-2596358428/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-71570-2596358428/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file)</pre>
