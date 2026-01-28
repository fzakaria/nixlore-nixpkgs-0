From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.luafilesystem: 1.8.0 -> 1.9.0
Date: Wed, 28 Jan 2026 08:57:42 +0000
Message-ID: <484662.c3809914514@nixpkgs.nixlore.dev>
In-Reply-To: <484662@nixpkgs.nixlore.dev>
References: <484662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484662#issuecomment-3809914514
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484662`
Commit: `ed546df2177f1595059e60edaf016e2fd80046fe`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- d-seams
- lua55Packages.fzy
- lua55Packages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- mudlet
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-dev-nvim
- vimPlugins.rocks-git-nvim
- vimPlugins.rocks-nvim

  :white_check_mark: 196 packages built:

- awesome
- awesome.doc
- corsix-th
- lua51Packages.argparse
- lua51Packages.busted
- lua51Packages.cassowary
- lua51Packages.cldr
- lua51Packages.cyan
- lua51Packages.fluent
- lua51Packages.fzy
- lua51Packages.grug-far-nvim
- lua51Packages.haskell-tools-nvim
- lua51Packages.ldoc
- lua51Packages.llscheck
- lua51Packages.luacheck
- lua51Packages.luafilesystem
- lua51Packages.lualine-nvim
- lua51Packages.luaprompt
- lua51Packages.luarocks-build-treesitter-parser
- lua51Packages.luarocks-build-treesitter-parser-cpp
- lua51Packages.lz-n
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.lzn-auto-require
- lua51Packages.moonscript
- lua51Packages.neorg
- lua51Packages.neorg-interim-ls
- lua51Packages.neotest
- lua51Packages.nfd
- lua51Packages.nvim-nio
- lua51Packages.orgmode
- lua51Packages.pathlib-nvim
- lua51Packages.penlight
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rtp-nvim
- lua51Packages.rustaceanvim
- lua51Packages.sofa
- lua51Packages.teal-language-server
- lua51Packages.tl
- lua51Packages.tree-sitter-http
- lua51Packages.tree-sitter-norg
- lua51Packages.tree-sitter-orgmode
- lua51Packages.vusted
- luaPackages.argparse (lua52Packages.argparse)
- luaPackages.busted (lua52Packages.busted)
- luaPackages.cassowary (lua52Packages.cassowary)
- luaPackages.cldr (lua52Packages.cldr)
- luaPackages.cyan (lua52Packages.cyan)
- luaPackages.fluent (lua52Packages.fluent)
- luaPackages.fzy (lua52Packages.fzy)
- luaPackages.ldoc (lua52Packages.ldoc)
- luaPackages.llscheck (lua52Packages.llscheck)
- luaPackages.luacheck (lua52Packages.luacheck)
- luaPackages.luafilesystem (lua52Packages.luafilesystem)
- luaPackages.luaprompt (lua52Packages.luaprompt)
- luaPackages.luarocks-build-treesitter-parser (lua52Packages.luarocks-build-treesitter-parser)
- luaPackages.luarocks-build-treesitter-parser-cpp (lua52Packages.luarocks-build-treesitter-parser-cpp)
- luaPackages.moonscript (lua52Packages.moonscript)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.penlight (lua52Packages.penlight)
- luaPackages.rest-nvim (lua52Packages.rest-nvim)
- luaPackages.sofa (lua52Packages.sofa)
- luaPackages.teal-language-server (lua52Packages.teal-language-server)
- luaPackages.tl (lua52Packages.tl)
- luaPackages.tree-sitter-http (lua52Packages.tree-sitter-http)
- luaPackages.vusted (lua52Packages.vusted)
- lua53Packages.argparse
- lua53Packages.busted
- lua53Packages.cassowary
- lua53Packages.cldr
- lua53Packages.cyan
- lua53Packages.digestif
- lua53Packages.fluent
- lua53Packages.fzy
- lua53Packages.ldoc
- lua53Packages.llscheck
- lua53Packages.luacheck
- lua53Packages.luafilesystem
- lua53Packages.luaprompt
- lua53Packages.luarocks-build-treesitter-parser
- lua53Packages.luarocks-build-treesitter-parser-cpp
- lua53Packages.moonscript
- lua53Packages.neotest
- lua53Packages.penlight
- lua53Packages.rest-nvim
- lua53Packages.sofa
- lua53Packages.teal-language-server
- lua53Packages.tl
- lua53Packages.tree-sitter-http
- lua53Packages.vusted
- lua54Packages.argparse
- lua54Packages.busted
- lua54Packages.cassowary
- lua54Packages.cldr
- lua54Packages.cyan
- lua54Packages.digestif
- lua54Packages.fluent
- lua54Packages.fzy
- lua54Packages.llscheck
- lua54Packages.luacheck
- lua54Packages.luafilesystem
- lua54Packages.luaprompt
- lua54Packages.luarocks-build-treesitter-parser
- lua54Packages.luarocks-build-treesitter-parser-cpp
- lua54Packages.moonscript
- lua54Packages.penlight
- lua54Packages.rest-nvim
- lua54Packages.sofa
- lua54Packages.teal-language-server
- lua54Packages.tl
- lua54Packages.tree-sitter-http
- lua54Packages.vusted
- lua55Packages.busted
- lua55Packages.cassowary
- lua55Packages.cldr
- lua55Packages.digestif
- lua55Packages.luafilesystem
- lua55Packages.luarocks-build-treesitter-parser
- lua55Packages.luarocks-build-treesitter-parser-cpp
- lua55Packages.penlight
- lua55Packages.tree-sitter-http
- lua55Packages.vusted
- luajitPackages.argparse
- luajitPackages.busted
- luajitPackages.cassowary
- luajitPackages.cldr
- luajitPackages.cyan
- luajitPackages.fluent
- luajitPackages.fzy
- luajitPackages.grug-far-nvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.ldoc
- luajitPackages.llscheck
- luajitPackages.luacheck
- luajitPackages.luafilesystem
- luajitPackages.lualine-nvim
- luajitPackages.luaprompt
- luajitPackages.luarocks-build-treesitter-parser
- luajitPackages.luarocks-build-treesitter-parser-cpp
- luajitPackages.lz-n
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.lzn-auto-require
- luajitPackages.moonscript
- luajitPackages.neorg
- luajitPackages.neorg-interim-ls
- luajitPackages.neotest
- luajitPackages.nfd
- luajitPackages.nvim-nio
- luajitPackages.orgmode
- luajitPackages.pathlib-nvim
- luajitPackages.penlight
- luajitPackages.rest-nvim
- luajitPackages.rtp-nvim
- luajitPackages.rustaceanvim
- luajitPackages.sofa
- luajitPackages.teal-language-server
- luajitPackages.tl
- luajitPackages.tree-sitter-http
- luajitPackages.tree-sitter-norg
- luajitPackages.tree-sitter-orgmode
- luajitPackages.vusted
- luakit
- mpvScripts.mpv-webm
- nelua
- nvimpager
- olympus
- olympus-unwrapped
- prosody
- rehex
- sile
- sile.dev
- sile.doc
- sile.man
- tests.writers.simple.luaNoLibs
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.lualine-nvim
- vimPlugins.lz-n
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.lzn-auto-require
- vimPlugins.neorg
- vimPlugins.neorg-interim-ls
- vimPlugins.neotest
- vimPlugins.nvim-nio
- vimPlugins.orgmode
- vimPlugins.rest-nvim
- vimPlugins.rtp-nvim
- vimPlugins.rustaceanvim
- wordgrinder
- z-lua

---

Error logs: `x86_64-linux`

d-seams
<pre>[ 38%] Building CXX object src/CMakeFiles/yodaLib.dir/generic.cpp.o
[ 38%] Building CXX object src/CMakeFiles/yodaLib.dir/topo_one_dim.cpp.o
[ 41%] Building CXX object src/CMakeFiles/yodaLib.dir/topo_bulk.cpp.o
[ 45%] Building CXX object src/CMakeFiles/yodaLib.dir/topo_two_dim.cpp.o
[ 48%] Building CXX object src/CMakeFiles/yodaLib.dir/order_parameter.cpp.o
[ 51%] Building CXX object src/CMakeFiles/yodaLib.dir/cluster.cpp.o
In file included from /build/source/src/opt_parser.cpp:1:
In file included from /build/source/src/include/internal/opt_parser.h:5:
/build/source/src/include/external/cxxopts.hpp:85:5: error: unknown type name &#x27;uint8_t&#x27;
   85 |     uint8_t major, minor, patch;
      |     ^
/build/source/src/include/external/cxxopts.hpp:876:13: error: unknown type name &#x27;uint8_t&#x27;
  876 |       const uint8_t       base        = int_desc.base.length() &gt; 0 ? 16 : 10;
      |             ^
[ 54%] Building CXX object src/CMakeFiles/yodaLib.dir/rdf2d.cpp.o
2 errors generated.
make[2]: *** [src/CMakeFiles/yodaLib.dir/build.make:191: src/CMakeFiles/yodaLib.dir/opt_parser.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:197: src/CMakeFiles/yodaLib.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

lua55Packages.fzy
<pre>unpacking source archive /nix/store/5ha03ar5yq4v71qlq36znlldyxrkh784-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
/nix/store/wv1d2i3y78mxpwk2rjr3wsmj0n9cn9s3-lua-5.5.0/bin/lua: ...9mrlw-lua5.5-penlight-1.15.0-1/share/lua/5.5/pl/path.lua:26: pl.path requires LuaFileSystem
stack traceback:
	[C]: in global &#x27;error&#x27;
	...9mrlw-lua5.5-penlight-1.15.0-1/share/lua/5.5/pl/path.lua:26: in main chunk
	[C]: in global &#x27;require&#x27;
	...8y-lua5.5-busted-2.3.0-1/share/lua/5.5/busted/runner.lua:11: in function &#x27;busted.runner&#x27;
	...d-2.3.0-1/busted-2.3.0-1-rocks/busted/2.3.0-1/bin/busted:3: in main chunk
	[C]: in ?</pre>

luajitPackages.rocks-nvim
<pre>Error → ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua @ 66
Rocks pin/unpin pin/unpin plugin with only version
...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: Test task failed with message:
The coroutine failed with this message:
spec/operations/pin_commands_spec.lua:31: Expected objects to be the same.
Passed in:
(table: 0x7ffff5387e80) {
 *[1] = &#x27;rocks.nvim&#x27; }
Expected:
(table: 0x7ffff5387ff0) { }
stack traceback:
	[C]: in function &#x27;throw&#x27;
	...8-luajit2.1-busted-2.3.0-1/share/lua/5.1/busted/core.lua:149: in function &#x27;error&#x27;
	...it2.1-luassert-1.9.0-1/share/lua/5.1/luassert/assert.lua:51: in function &#x27;same&#x27;
	spec/operations/pin_commands_spec.lua:31: in function &lt;spec/operations/pin_commands_spec.lua:26&gt;

stack traceback:
	...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function &lt;...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31&gt;

E5113: Error while calling lua chunk: [NULL]</pre>

mudlet
<pre>/build/source/3rdparty/edbee-lib/vendor/onig/st.c: In function &#x27;find_table_bin_ptr_and_reserve&#x27;:
/build/source/3rdparty/edbee-lib/vendor/onig/st.c:175:40: error: too many arguments to function &#x27;(int (*)(void))tab-&gt;type-&gt;compare&#x27;; expected 0, have 2
  175 | #define EQUAL(tab,x,y) ((x) == (y) || (*(tab)-&gt;type-&gt;compare)((x),(y)) == 0)
      |                                       ~^~~~~~~~~~~~~~~~~~~~~~ ~~~
/build/source/3rdparty/edbee-lib/vendor/onig/st.c:177:35: note: in expansion of macro &#x27;EQUAL&#x27;
  177 |     ((ptr)-&gt;hash == (hash_val) &amp;&amp; EQUAL((tab), (key_), (ptr)-&gt;key))
      |                                   ^~~~~
/build/source/3rdparty/edbee-lib/vendor/onig/st.c:1032:17: note: in expansion of macro &#x27;PTR_EQUAL&#x27;
 1032 |             if (PTR_EQUAL(tab, &amp;entries[entry_index - ENTRY_BASE], curr_hash_value, key))
      |                 ^~~~~~~~~
/build/source/3rdparty/edbee-lib/vendor/onig/st.c: In function &#x27;st_general_foreach&#x27;:
/build/source/3rdparty/edbee-lib/vendor/onig/st.c:1505:19: error: too many arguments to function &#x27;func&#x27;; expected 0, have 4
 1505 |         retval = (*func)(key, curr_entry_ptr-&gt;record, arg, 0);
      |                  ~^~~~~~ ~~~
/build/source/3rdparty/edbee-lib/vendor/onig/st.c:1519:27: error: too many arguments to function &#x27;func&#x27;; expected 0, have 4
 1519 |                 retval = (*func)(0, 0, arg, 1);
      |                          ~^~~~~~ ~
make[2]: *** [3rdparty/edbee-lib/edbee-lib/CMakeFiles/edbee-lib.dir/build.make:1353: 3rdparty/edbee-lib/edbee-lib/CMakeFiles/edbee-lib.dir/__/vendor/onig/st.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:452: 3rdparty/edbee-lib/edbee-lib/CMakeFiles/edbee-lib.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
