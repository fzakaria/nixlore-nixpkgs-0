From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycrdt: 0.12.44 -> 0.12.45
Date: Fri, 30 Jan 2026 23:53:34 +0000
Message-ID: <485204.c3826531210@nixpkgs.nixlore.dev>
In-Reply-To: <485204@nixpkgs.nixlore.dev>
References: <485204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485204#issuecomment-3826531210
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485204`
Commit: `2e746fef3e73e17555265fbf2a2b152a81942962`

---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- lasuite-docs
- lasuite-docs.dist
- open-webui
- open-webui.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.jupyter-ydoc
- python313Packages.jupyter-ydoc.dist
- python313Packages.pycrdt
- python313Packages.pycrdt-store
- python313Packages.pycrdt-store.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist
- python313Packages.pycrdt.dist
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration.dist
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-server-ydoc.dist
- python314Packages.jupyter-ydoc
- python314Packages.jupyter-ydoc.dist
- python314Packages.pycrdt
- python314Packages.pycrdt-store
- python314Packages.pycrdt-store.dist
- python314Packages.pycrdt-websocket
- python314Packages.pycrdt-websocket.dist
- python314Packages.pycrdt.dist

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- lasuite-docs
- lasuite-docs.dist
- open-webui
- open-webui.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.jupyter-ydoc
- python313Packages.jupyter-ydoc.dist
- python313Packages.pycrdt
- python313Packages.pycrdt-store
- python313Packages.pycrdt-store.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist
- python313Packages.pycrdt.dist
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration.dist
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-server-ydoc.dist
- python314Packages.jupyter-ydoc
- python314Packages.jupyter-ydoc.dist
- python314Packages.pycrdt
- python314Packages.pycrdt-store
- python314Packages.pycrdt-store.dist
- python314Packages.pycrdt-websocket
- python314Packages.pycrdt-websocket.dist
- python314Packages.pycrdt.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- lasuite-docs
- lasuite-docs.dist

  :white_check_mark: 24 packages built:

- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.jupyter-ydoc
- python313Packages.jupyter-ydoc.dist
- python313Packages.pycrdt
- python313Packages.pycrdt-store
- python313Packages.pycrdt-store.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist
- python313Packages.pycrdt.dist
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration.dist
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-server-ydoc.dist
- python314Packages.jupyter-ydoc
- python314Packages.jupyter-ydoc.dist
- python314Packages.pycrdt
- python314Packages.pycrdt-store
- python314Packages.pycrdt-store.dist
- python314Packages.pycrdt-websocket
- python314Packages.pycrdt-websocket.dist
- python314Packages.pycrdt.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- lasuite-docs
- lasuite-docs.dist

  :white_check_mark: 24 packages built:

- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.jupyter-ydoc
- python313Packages.jupyter-ydoc.dist
- python313Packages.pycrdt
- python313Packages.pycrdt-store
- python313Packages.pycrdt-store.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist
- python313Packages.pycrdt.dist
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration.dist
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-server-ydoc.dist
- python314Packages.jupyter-ydoc
- python314Packages.jupyter-ydoc.dist
- python314Packages.pycrdt
- python314Packages.pycrdt-store
- python314Packages.pycrdt-store.dist
- python314Packages.pycrdt-websocket
- python314Packages.pycrdt-websocket.dist
- python314Packages.pycrdt.dist

---

Error logs: `x86_64-darwin`

lasuite-docs
<pre>/nix/store/m9ysf3m6yp7dzhdl6mpjms7cqmdbyims-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/m9ysf3m6yp7dzhdl6mpjms7cqmdbyims-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        Li</pre>

---

Error logs: `aarch64-darwin`

lasuite-docs
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 919, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 879, in _load_backward_compatible
  File &quot;/nix/store/h3861d5jc1604zn01hxd6ki9lpwqjyss-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/var/nix/builds/nix-45625-3073499991/source/src/backend/impress/settings.py&quot;, line 1019, in &lt;module&gt;
    class Production(Base):
    ...&lt;74 lines&gt;...
        }
  File &quot;/nix/var/nix/builds/nix-45625-3073499991/source/src/backend/impress/settings.py&quot;, line 1034, in Production
    gethostbyname(gethostname()),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>
