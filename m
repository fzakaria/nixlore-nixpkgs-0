From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update on 2025-10-20
Date: Mon, 20 Oct 2025 22:20:34 +0000
Message-ID: <453994.c3423940470@nixpkgs.nixlore.dev>
In-Reply-To: <453994@nixpkgs.nixlore.dev>
References: <453994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453994#issuecomment-3423940470
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453994`
Commit: `6ce436d5b71d5ab2f130f92adaaf39620dd40892`

---
### `x86_64-linux`

  :white_check_mark: 53 packages built:

- knot-resolver
- knot-resolver.dev
- lua51Packages.fzf-lua
- lua51Packages.gitsigns-nvim
- lua51Packages.grug-far-nvim
- lua51Packages.http
- lua51Packages.lualine-nvim
- lua51Packages.luaossl
- lua51Packages.neotest
- lua51Packages.nvim-cmp
- lua51Packages.papis-nvim
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.http (lua52Packages.http)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.luaossl (lua52Packages.luaossl)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.http
- lua53Packages.lualine-nvim
- lua53Packages.luaossl
- lua53Packages.neotest
- lua53Packages.nvim-cmp
- lua53Packages.papis-nvim
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.http
- lua54Packages.lualine-nvim
- lua54Packages.luaossl
- luajitPackages.fzf-lua
- luajitPackages.gitsigns-nvim
- luajitPackages.grug-far-nvim
- luajitPackages.http
- luajitPackages.lualine-nvim
- luajitPackages.luaossl
- luajitPackages.neotest
- luajitPackages.nvim-cmp
- luajitPackages.papis-nvim
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.gitsigns-nvim
- vimPlugins.grug-far-nvim
- vimPlugins.lualine-nvim
- vimPlugins.neotest
- vimPlugins.nvim-cmp
- vimPlugins.papis-nvim
- vimPlugins.rustaceanvim
- vimPlugins.sg-nvim
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- lua51Packages.neotest
- luaPackages.neotest (lua52Packages.neotest)
- luajitPackages.neotest
- vimPlugins.neotest
- vimPlugins.rustaceanvim

  :white_check_mark: 47 packages built:

- knot-resolver
- knot-resolver.dev
- lua51Packages.fzf-lua
- lua51Packages.gitsigns-nvim
- lua51Packages.grug-far-nvim
- lua51Packages.http
- lua51Packages.lualine-nvim
- lua51Packages.luaossl
- lua51Packages.nvim-cmp
- lua51Packages.papis-nvim
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.http (lua52Packages.http)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.luaossl (lua52Packages.luaossl)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.http
- lua53Packages.lualine-nvim
- lua53Packages.luaossl
- lua53Packages.neotest
- lua53Packages.nvim-cmp
- lua53Packages.papis-nvim
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.http
- lua54Packages.lualine-nvim
- lua54Packages.luaossl
- luajitPackages.fzf-lua
- luajitPackages.gitsigns-nvim
- luajitPackages.grug-far-nvim
- luajitPackages.http
- luajitPackages.lualine-nvim
- luajitPackages.luaossl
- luajitPackages.nvim-cmp
- luajitPackages.papis-nvim
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.gitsigns-nvim
- vimPlugins.grug-far-nvim
- vimPlugins.lualine-nvim
- vimPlugins.nvim-cmp
- vimPlugins.papis-nvim
- vimPlugins.sg-nvim

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- knot-resolver
- knot-resolver.dev

  :white_check_mark: 52 packages built:

- lua51Packages.fzf-lua
- lua51Packages.gitsigns-nvim
- lua51Packages.grug-far-nvim
- lua51Packages.http
- lua51Packages.lualine-nvim
- lua51Packages.luaossl
- lua51Packages.neotest
- lua51Packages.nvim-cmp
- lua51Packages.papis-nvim
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.http (lua52Packages.http)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.luaossl (lua52Packages.luaossl)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.http
- lua53Packages.lualine-nvim
- lua53Packages.luaossl
- lua53Packages.neotest
- lua53Packages.nvim-cmp
- lua53Packages.papis-nvim
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.http
- lua54Packages.lualine-nvim
- lua54Packages.luaossl
- lua54Packages.papis-nvim
- luajitPackages.fzf-lua
- luajitPackages.gitsigns-nvim
- luajitPackages.grug-far-nvim
- luajitPackages.http
- luajitPackages.lualine-nvim
- luajitPackages.luaossl
- luajitPackages.neotest
- luajitPackages.nvim-cmp
- luajitPackages.papis-nvim
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.gitsigns-nvim
- vimPlugins.grug-far-nvim
- vimPlugins.lualine-nvim
- vimPlugins.neotest
- vimPlugins.nvim-cmp
- vimPlugins.papis-nvim
- vimPlugins.rustaceanvim
- vimPlugins.sg-nvim
- vimPlugins.vectorcode-nvim

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- knot-resolver
- knot-resolver.dev

  :white_check_mark: 52 packages built:

- lua51Packages.fzf-lua
- lua51Packages.gitsigns-nvim
- lua51Packages.grug-far-nvim
- lua51Packages.http
- lua51Packages.lualine-nvim
- lua51Packages.luaossl
- lua51Packages.neotest
- lua51Packages.nvim-cmp
- lua51Packages.papis-nvim
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.http (lua52Packages.http)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.luaossl (lua52Packages.luaossl)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.http
- lua53Packages.lualine-nvim
- lua53Packages.luaossl
- lua53Packages.neotest
- lua53Packages.nvim-cmp
- lua53Packages.papis-nvim
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.http
- lua54Packages.lualine-nvim
- lua54Packages.luaossl
- lua54Packages.papis-nvim
- luajitPackages.fzf-lua
- luajitPackages.gitsigns-nvim
- luajitPackages.grug-far-nvim
- luajitPackages.http
- luajitPackages.lualine-nvim
- luajitPackages.luaossl
- luajitPackages.neotest
- luajitPackages.nvim-cmp
- luajitPackages.papis-nvim
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.gitsigns-nvim
- vimPlugins.grug-far-nvim
- vimPlugins.lualine-nvim
- vimPlugins.neotest
- vimPlugins.nvim-cmp
- vimPlugins.papis-nvim
- vimPlugins.rustaceanvim
- vimPlugins.sg-nvim
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-linux`

lua51Packages.neotest
<pre>Success ||      neotest client reading positions when looking for new directory it reads the new directory
Success ||      neotest client reading positions discovery.enabled = false doesn&#x27;t scan directories by default
Success ||      neotest client reading positions discovery.enabled = false doesn&#x27;t scan directories by default in configured project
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
Success ||      neotest</pre>

luaPackages.neotest
<pre>Success ||      neotest client running tests with streamed results streams output data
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
========================================
Scheduling: tests/unit/client/events_spec.lua

========================================
Testing:        /build/source/tests/unit/client/state_spec.lua
Success ||      client state position state stores update as root when given first tree
Success ||      client state position state emits discover_positions event on update
Success ||      client state posi</pre>

luajitPackages.neotest
<pre>Success ||      jump consumer prev failure goes to prev failure
Success ||      jump consumer prev failure goes to first failure
Success ||      jump consumer last goes to last run test

Success:        11
Failed :        0
Errors :        0
========================================

========================================
Testing:        /build/source/tests/unit/types/tree_spec.lua
Success ||      neotest tree parses lists
Success ||      neotest tree provides key access
Success ||      neotest tree iterates in order
Success ||      neotest tree iterates with predicate

Success:        4
Failed :        0
Errors :        0
========================================        </pre>

---

Error logs: `x86_64-darwin`

knot-resolver
<pre>29/35 knot-resolver:unit / unit.pack                                       OK              4.68s
30/35 knot-resolver:unit / unit.queue                                      OK              4.80s
31/35 knot-resolver:unit / unit.trie                                       OK              7.74s
32/35 knot-resolver:unit / unit.rplan                                      OK              7.87s
33/35 knot-resolver:unit / unit.utils                                      OK              7.90s
34/35 knot-resolver:unit / unit.zonecut                                    OK              7.98s
35/35 knot-resolver:unit / unit.module                                     OK              8.11s

Summary of Failures:

11/35 knot-resolver:postinstall+config / config.policy             FAIL            0.29s   exit status 2
23/35 knot-resolver:postinstall+config+skip_asan / config.http.tls FAIL            1.22s   exit status 2
24/35 knot-resolver:postinstall+config / config.daf_http           FAIL            1.37s   exit status 1
25/35 knot-resolver:postinstall+config / config.http.doh           FAIL            1.36s   exit status 1

Ok:                28
Fail:              4
Skipped:           3

Full log written to /nix/var/nix/builds/nix-63103-1242899314/knot-resolver-5.7.6/build/meson-logs/testlog.txt</pre>

---

Error logs: `aarch64-darwin`

knot-resolver
<pre>29/35 knot-resolver:postinstall+config / config.cache.clear                OK              1.93s
30/35 knot-resolver:postinstall+config / config.prefill                    OK              2.00s
31/35 knot-resolver:postinstall+config / config.zimport                    OK              2.02s
32/35 knot-resolver:unit / unit.rplan                                      OK              0.65s
33/35 knot-resolver:unit / unit.utils                                      OK              0.74s
34/35 knot-resolver:unit / unit.zonecut                                    OK              0.71s
35/35 knot-resolver:unit / unit.module                                     OK              1.01s

Summary of Failures:

12/35 knot-resolver:postinstall+config / config.policy             FAIL            0.08s   exit status 2
20/35 knot-resolver:postinstall+config+skip_asan / config.http.tls FAIL            0.60s   exit status 2
21/35 knot-resolver:postinstall+config / config.daf_http           FAIL            0.63s   exit status 1
22/35 knot-resolver:postinstall+config / config.http.doh           FAIL            0.62s   exit status 1

Ok:                28
Fail:              4
Skipped:           3

Full log written to /nix/var/nix/builds/nix-63385-2142499087/knot-resolver-5.7.6/build/meson-logs/testlog.txt</pre>
