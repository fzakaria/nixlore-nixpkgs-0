From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update on 2025-08-30
Date: Sun, 31 Aug 2025 09:13:01 +0000
Message-ID: <435155.c3239941802@nixpkgs.nixlore.dev>
In-Reply-To: <435155@nixpkgs.nixlore.dev>
References: <435155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435155#issuecomment-3239941802
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435155`
Commit: `3a5a643cb2d6be581439afbf7e355a7e4fdebb6f`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- lua51Packages.fzf-lua
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.neotest (lua52Packages.neotest)
- lua53Packages.fzf-lua
- lua54Packages.fzf-lua
- luajitPackages.fzf-lua
- vimPlugins.fzf-lua
- vimPlugins.live-preview-nvim
- vimPlugins.vectorcode-nvim

  :white_check_mark: 78 packages built:

- lua51Packages.haskell-tools-nvim
- lua51Packages.lsp-progress-nvim
- lua51Packages.lua-rtoml
- lua51Packages.luarocks-build-rust-mlua
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.neotest
- lua51Packages.rapidjson
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rustaceanvim
- lua51Packages.tiktoken_core
- lua51Packages.toml-edit
- luaPackages.haskell-tools-nvim (lua52Packages.haskell-tools-nvim)
- luaPackages.lsp-progress-nvim (lua52Packages.lsp-progress-nvim)
- luaPackages.lua-rtoml (lua52Packages.lua-rtoml)
- luaPackages.luarocks-build-rust-mlua (lua52Packages.luarocks-build-rust-mlua)
- luaPackages.lze (lua52Packages.lze)
- luaPackages.rapidjson (lua52Packages.rapidjson)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- luaPackages.rocks-git-nvim (lua52Packages.rocks-git-nvim)
- luaPackages.rocks-nvim (lua52Packages.rocks-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.toml-edit (lua52Packages.toml-edit)
- lua53Packages.haskell-tools-nvim
- lua53Packages.lsp-progress-nvim
- lua53Packages.lua-rtoml
- lua53Packages.luarocks-build-rust-mlua
- lua53Packages.lze
- lua53Packages.neotest
- lua53Packages.rapidjson
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-dev-nvim
- lua53Packages.rocks-git-nvim
- lua53Packages.rocks-nvim
- lua53Packages.rustaceanvim
- lua53Packages.tiktoken_core
- lua53Packages.toml-edit
- lua54Packages.haskell-tools-nvim
- lua54Packages.lsp-progress-nvim
- lua54Packages.lua-rtoml
- lua54Packages.luarocks-build-rust-mlua
- lua54Packages.lze
- lua54Packages.rapidjson
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-dev-nvim
- lua54Packages.rocks-git-nvim
- lua54Packages.rocks-nvim
- lua54Packages.rustaceanvim
- lua54Packages.tiktoken_core
- lua54Packages.toml-edit
- luajitPackages.haskell-tools-nvim
- luajitPackages.lsp-progress-nvim
- luajitPackages.lua-rtoml
- luajitPackages.luarocks-build-rust-mlua
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.neotest
- luajitPackages.rapidjson
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rustaceanvim
- luajitPackages.tiktoken_core
- luajitPackages.toml-edit
- vimPlugins.haskell-tools-nvim
- vimPlugins.lsp-progress-nvim
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.neotest
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rustaceanvim

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- lua51Packages.neotest
- luaPackages.neotest (lua52Packages.neotest)
- lua53Packages.neotest
- luajitPackages.neotest
- vimPlugins.neotest
- vimPlugins.rustaceanvim

  :white_check_mark: 80 packages built:

- lua51Packages.fzf-lua
- lua51Packages.haskell-tools-nvim
- lua51Packages.lsp-progress-nvim
- lua51Packages.lua-rtoml
- lua51Packages.luarocks-build-rust-mlua
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.rapidjson
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rustaceanvim
- lua51Packages.tiktoken_core
- lua51Packages.toml-edit
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.haskell-tools-nvim (lua52Packages.haskell-tools-nvim)
- luaPackages.lsp-progress-nvim (lua52Packages.lsp-progress-nvim)
- luaPackages.lua-rtoml (lua52Packages.lua-rtoml)
- luaPackages.luarocks-build-rust-mlua (lua52Packages.luarocks-build-rust-mlua)
- luaPackages.lze (lua52Packages.lze)
- luaPackages.rapidjson (lua52Packages.rapidjson)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- luaPackages.rocks-git-nvim (lua52Packages.rocks-git-nvim)
- luaPackages.rocks-nvim (lua52Packages.rocks-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.toml-edit (lua52Packages.toml-edit)
- lua53Packages.fzf-lua
- lua53Packages.haskell-tools-nvim
- lua53Packages.lsp-progress-nvim
- lua53Packages.lua-rtoml
- lua53Packages.luarocks-build-rust-mlua
- lua53Packages.lze
- lua53Packages.rapidjson
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-dev-nvim
- lua53Packages.rocks-git-nvim
- lua53Packages.rocks-nvim
- lua53Packages.rustaceanvim
- lua53Packages.tiktoken_core
- lua53Packages.toml-edit
- lua54Packages.fzf-lua
- lua54Packages.haskell-tools-nvim
- lua54Packages.lsp-progress-nvim
- lua54Packages.lua-rtoml
- lua54Packages.luarocks-build-rust-mlua
- lua54Packages.lze
- lua54Packages.rapidjson
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-dev-nvim
- lua54Packages.rocks-git-nvim
- lua54Packages.rocks-nvim
- lua54Packages.rustaceanvim
- lua54Packages.tiktoken_core
- lua54Packages.toml-edit
- luajitPackages.fzf-lua
- luajitPackages.haskell-tools-nvim
- luajitPackages.lsp-progress-nvim
- luajitPackages.lua-rtoml
- luajitPackages.luarocks-build-rust-mlua
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.rapidjson
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rustaceanvim
- luajitPackages.tiktoken_core
- luajitPackages.toml-edit
- vimPlugins.fzf-lua
- vimPlugins.haskell-tools-nvim
- vimPlugins.live-preview-nvim
- vimPlugins.lsp-progress-nvim
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- lua51Packages.rocks-dev-nvim

  :white_check_mark: 81 packages built:

- lua51Packages.fzf-lua
- lua51Packages.haskell-tools-nvim
- lua51Packages.lsp-progress-nvim
- lua51Packages.luarocks-build-rust-mlua
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.neotest
- lua51Packages.rapidjson
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rustaceanvim
- lua51Packages.tiktoken_core
- lua51Packages.toml-edit
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.haskell-tools-nvim (lua52Packages.haskell-tools-nvim)
- luaPackages.lsp-progress-nvim (lua52Packages.lsp-progress-nvim)
- luaPackages.luarocks-build-rust-mlua (lua52Packages.luarocks-build-rust-mlua)
- luaPackages.lze (lua52Packages.lze)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.rapidjson (lua52Packages.rapidjson)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- luaPackages.rocks-git-nvim (lua52Packages.rocks-git-nvim)
- luaPackages.rocks-nvim (lua52Packages.rocks-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.toml-edit (lua52Packages.toml-edit)
- lua53Packages.fzf-lua
- lua53Packages.haskell-tools-nvim
- lua53Packages.lsp-progress-nvim
- lua53Packages.luarocks-build-rust-mlua
- lua53Packages.lze
- lua53Packages.neotest
- lua53Packages.rapidjson
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-dev-nvim
- lua53Packages.rocks-git-nvim
- lua53Packages.rocks-nvim
- lua53Packages.rustaceanvim
- lua53Packages.tiktoken_core
- lua53Packages.toml-edit
- lua54Packages.fzf-lua
- lua54Packages.haskell-tools-nvim
- lua54Packages.lsp-progress-nvim
- lua54Packages.luarocks-build-rust-mlua
- lua54Packages.lze
- lua54Packages.rapidjson
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-dev-nvim
- lua54Packages.rocks-git-nvim
- lua54Packages.rocks-nvim
- lua54Packages.rustaceanvim
- lua54Packages.tiktoken_core
- lua54Packages.toml-edit
- luajitPackages.fzf-lua
- luajitPackages.haskell-tools-nvim
- luajitPackages.lsp-progress-nvim
- luajitPackages.luarocks-build-rust-mlua
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.neotest
- luajitPackages.rapidjson
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rustaceanvim
- luajitPackages.tiktoken_core
- luajitPackages.toml-edit
- vimPlugins.fzf-lua
- vimPlugins.haskell-tools-nvim
- vimPlugins.live-preview-nvim
- vimPlugins.lsp-progress-nvim
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.neotest
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rustaceanvim
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

lua51Packages.fzf-lua
<pre>  16|~      │                                                 │
  17|~      │                                                 │
  18|~      │                                                 │
  19|~      │                                                 │
  20|~      │                                                 │
  21|~      │                                                 │
  22|~      ╰─────────────────────────────────────────────────╯
  23|~
  24|[No Name]                                     0,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --                                1,0-1         All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:268
    /build/source/lua/fzf-lua/test/helpers.lua:483
    tests/api_spec.lua:54

make: *** [Makefile:15: test] Error 1</pre>

luaPackages.fzf-lua
<pre>  16|│                                                              │
  17|│                                                              │
  18|│                                                              │
  19|│                                                              │
  20|│                                                              │
  21|│                                                              │
  22|│                                                              │
  23|╰──────────────────────────────────────────────────────────────╯
  24|<7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/sh 1,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:268
    /build/source/lua/fzf-lua/test/helpers.lua:483
    tests/win_spec.lua:171

make: *** [Makefile:15: test] Error 1</pre>

luaPackages.neotest
<pre>            stack traceback:
            	...wf1-lua5.2-nvim-nio-1.10.1-1/share/lua/5.2/nio/tests.lua:48: in function <...wf1-lua5.2-nvim-nio-1.10.1-1/share/lua/5.2/nio/tests.lua:31>

Success	||	integrated strategy opens attach window

Success: 	4
Failed : 	1
Errors : 	0
========================================
Tests Failed. Exit: 1

========================================
Testing: 	/build/source/tests/unit/client/events_spec.lua
Success	||	events processor emits event
Success	||	events processor emits events with arguments

Success: 	2
Failed : 	0
Errors : 	0
========================================	</pre>

lua53Packages.fzf-lua
<pre>  16|~      │                                                 │
  17|~      │                                                 │
  18|~      │                                                 │
  19|~      │                                                 │
  20|~      │                                                 │
  21|~      │                                                 │
  22|~      ╰─────────────────────────────────────────────────╯
  23|~
  24|[No Name]                                     0,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --                                1,0-1         All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:268
    /build/source/lua/fzf-lua/test/helpers.lua:483
    tests/api_spec.lua:187

make: *** [Makefile:15: test] Error 1</pre>

lua54Packages.fzf-lua
<pre>  16|~      │  11: bar                                        │
  17|~      │  12: baz                                        │
  18|~      │  13: foo                                        │
  19|~      │  14: bar                                        │
  20|~      │  15: baz                                        │
  21|~      │  16: foo                                        │
  22|~      ╰─────────────────────────────────────────────────╯
  23|~
  24|[No Name]                                     0,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --                                1,0-1         All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:268
    /build/source/lua/fzf-lua/test/helpers.lua:483
    tests/api_spec.lua:119

make: *** [Makefile:15: test] Error 1</pre>

luajitPackages.fzf-lua
<pre>  16|~      │                                                 │
  17|~      │                                                 │
  18|~      │                                                 │
  19|~      │                                                 │
  20|~      │                                                 │
  21|~      │                                                 │
  22|~      ╰─────────────────────────────────────────────────╯
  23|~
  24|[No Name]                                     0,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --                                1,0-1         All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:268
    /build/source/lua/fzf-lua/test/helpers.lua:483
    tests/files_spec.lua:28

make: *** [Makefile:15: test] Error 1</pre>

---

Error logs: `aarch64-linux`

lua51Packages.neotest
<pre>Success ||      neotest client reading positions when looking for new directory it reads the new directory
Success ||      neotest client reading positions discovery.enabled = false doesn't scan directories by default
Success ||      neotest client reading positions discovery.enabled = false doesn't scan directories by default in configured project
Success ||      neotest client reading positions discovery.enabled = false only scans buffers that are open when client starts
Success ||      neotest client reading positions discovery.enabled = false parses buffers as they are added
Success ||      neotest client reading positions discovery.enabled = false adds new buffers as to existing tree
Success ||      neotest client running tests using args provides env
Success ||      neotest client running tests using args provides cwd
Success ||      neotest client running tests reports running positions
Success ||      neotest client running tests runs multiple specs returned
Success ||      neotest client running tests uses spec strategy override
Success ||      neotest client running tests with unsupported roots supporting files breaks up directories to files
Success ||      neotest client running tests with unsupported roots supporting files sets results of directories as results are streamed
Success ||      neotest client running tests with unsupported roots breaks up files to tests
Success ||      neotest client running tests with unsupported roots breaks up namespaces to tests
Success ||      neotest client running tests attaching with position
Success ||      neotest client running tests attaching with child
Success ||      neotest client running tests stopping with position
Success ||      neotest client running tests stopping with child
Success ||      neotest client running tests with streamed results streams output data  </pre>

luaPackages.neotest
<pre>No tests below cursor
No tests above cursor

========================================
Testing:        /build/source/tests/unit/consumers/jump_spec.lua
Success ||      jump consumer next goes to first test
Success ||      jump consumer next failure goes to first failure
Success ||      jump consumer next failure goes to second failure
Success ||      jump consumer next goes to from first second test
Success ||      jump consumer next does nothing if no next test
Success ||      jump consumer prev goes to previous test
Success ||      jump consumer prev goes to previous test from top of test
Success ||      jump consumer prev doesn't jump to file
Success ||      jump consumer prev failure goes to prev failure
Success ||      jump consumer prev failure goes to first failure

Success:        10
Failed :        0
Errors :        0
========================================        </pre>

lua53Packages.neotest
<pre>Success ||      neotest client running tests with unsupported roots supporting files sets results of directories as results are streamed
Success ||      neotest client running tests with unsupported roots breaks up files to tests
Success ||      neotest client running tests with unsupported roots breaks up namespaces to tests
Success ||      neotest client running tests attaching with position
Success ||      neotest client running tests attaching with child
Success ||      neotest client running tests stopping with position
Success ||      neotest client running tests stopping with child
Success ||      neotest client running tests with streamed results streams output data
Success ||      neotest client running tests with streamed results emits streamed results
Success ||      neotest client running tests with streamed results attaches position
Success ||      neotest client running tests filling results fills results for dir from child files
Success ||      neotest client running tests filling results fills results for files from child files
Success ||      neotest client running tests filling results fills empty file as skipped
Success ||      neotest client running tests filling results fills results for namespaces from child tests
Success ||      neotest client running tests filling results fills test and namespace results fromm failed files

Success:        33
Failed :        0
Errors :        0
========================================        </pre>

luajitPackages.neotest
<pre>Success ||      jump consumer prev goes to previous test from top of test
Success ||      jump consumer prev doesn't jump to file
Success ||      jump consumer prev failure goes to prev failure
Success ||      jump consumer prev failure goes to first failure

Success:        10
Failed :        0
Errors :        0
========================================

========================================
Testing:        /build/source/tests/unit/consumers/output_panel_spec.lua
Success ||      neotest consumer - output_panel user forcefully closes the panel recreates terminal session if term channel is invalid
Success ||      neotest consumer - output_panel user forcefully closes the panel recreates panel buffer if it was closed
Success ||      neotest consumer - output_panel user forcefully closes the panel deletes panel buffer if it already exists with the same name

Success:        3
Failed :        0
Errors :        0
========================================        </pre>

---

Error logs: `aarch64-darwin`

lua51Packages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase</pre>
