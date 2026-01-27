From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: 0.11.5 -> 0.11.6
Date: Tue, 27 Jan 2026 02:30:21 +0000
Message-ID: <484182.c3802736032@nixpkgs.nixlore.dev>
In-Reply-To: <484182@nixpkgs.nixlore.dev>
References: <484182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484182#issuecomment-3802736032
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484182`
Commit: `fda6b0917a502c8198ef2de613dbad0efa411dca`

---
### `aarch64-darwin`

  :x: 13 packages failed to build:

- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- vimPlugins.coc-sumneko-lua
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-dev-nvim
- vimPlugins.rocks-git-nvim
- vimPlugins.rocks-nvim

  :white_check_mark: 566 packages built:

- gnvim
- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- lua51Packages.haskell-tools-nvim
- lua51Packages.lualine-nvim
- lua51Packages.lz-n
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.lzn-auto-require
- lua51Packages.neorg
- lua51Packages.neorg-interim-ls
- lua51Packages.neotest
- lua51Packages.nlua
- lua51Packages.nvim-nio
- lua51Packages.pathlib-nvim
- lua51Packages.rest-nvim
- lua51Packages.rtp-nvim
- lua51Packages.rustaceanvim
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.nlua (lua52Packages.nlua)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.nlua
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.nlua
- lua55Packages.fzf-lua
- lua55Packages.grug-far-nvim
- lua55Packages.nlua
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.lualine-nvim
- luajitPackages.lz-n
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.lzn-auto-require
- luajitPackages.neorg
- luajitPackages.neorg-interim-ls
- luajitPackages.neotest
- luajitPackages.nlua
- luajitPackages.nvim-nio
- luajitPackages.pathlib-nvim
- luajitPackages.rest-nvim
- luajitPackages.rtp-nvim
- luajitPackages.rustaceanvim
- lunarvim
- neovide
- neovim-qt
- neovim-qt-unwrapped
- neovim-unwrapped
- nvimpager
- panvimdoc
- spacevim
- tests.vim.test_vim_with_vim_nix
- tests.vim.test_vim_with_vim_nix_using_plug
- vim-startuptime
- vimPlugins.LanguageClient-neovim
- vimPlugins.avante-nvim
- vimPlugins.bitbake-vim
- vimPlugins.blink-cmp
- vimPlugins.blink-pairs
- vimPlugins.clangd_extensions-nvim
- vimPlugins.cmp-async-path
- vimPlugins.coc-basedpyright
- vimPlugins.coc-clangd
- vimPlugins.coc-cmake
- vimPlugins.coc-css
- vimPlugins.coc-diagnostic
- vimPlugins.coc-docker
- vimPlugins.coc-emmet
- vimPlugins.coc-eslint
- vimPlugins.coc-explorer
- vimPlugins.coc-flutter
- vimPlugins.coc-git
- vimPlugins.coc-go
- vimPlugins.coc-haxe
- vimPlugins.coc-highlight
- vimPlugins.coc-html
- vimPlugins.coc-java
- vimPlugins.coc-jest
- vimPlugins.coc-json
- vimPlugins.coc-lists
- vimPlugins.coc-markdownlint
- vimPlugins.coc-nginx
- vimPlugins.coc-pairs
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-r-lsp
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-sh
- vimPlugins.coc-smartf
- vimPlugins.coc-snippets
- vimPlugins.coc-solargraph
- vimPlugins.coc-spell-checker
- vimPlugins.coc-sqlfluff
- vimPlugins.coc-stylelint
- vimPlugins.coc-tabnine
- vimPlugins.coc-texlab
- vimPlugins.coc-toml
- vimPlugins.coc-tsserver
- vimPlugins.coc-vimlsp
- vimPlugins.coc-vimtex
- vimPlugins.coc-wxml
- vimPlugins.coc-yaml
- vimPlugins.coc-yank
- vimPlugins.codediff-nvim
- vimPlugins.codesnap-nvim
- vimPlugins.cord-nvim
- vimPlugins.corePlugins
- vimPlugins.fff-nvim
- vimPlugins.fzf-lua
- vimPlugins.fzf-wrapper
- vimPlugins.gitlab-vim
- vimPlugins.grug-far-nvim
- vimPlugins.hare-vim
- vimPlugins.haskell-tools-nvim
- vimPlugins.hurl
- vimPlugins.jsonfly-nvim
- vimPlugins.jupyter-api-nvim
- vimPlugins.lsp_lines-nvim
- vimPlugins.lualine-nvim
- vimPlugins.lz-n
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.lzn-auto-require
- vimPlugins.meson
- vimPlugins.moveline-nvim
- vimPlugins.neorg
- vimPlugins.neorg-interim-ls
- vimPlugins.neotest
- vimPlugins.nvim-dbee
- vimPlugins.nvim-julia-autotest
- vimPlugins.nvim-nio
- vimPlugins.nvim-spectre
- vimPlugins.nvim-treesitter-legacy-parsers.ada
- vimPlugins.nvim-treesitter-parsers.agda (vimPlugins.nvim-treesitter-legacy-parsers.agda)
- vimPlugins.nvim-treesitter-legacy-parsers.angular
- vimPlugins.nvim-treesitter-parsers.apex (vimPlugins.nvim-treesitter-legacy-parsers.apex)
- vimPlugins.nvim-treesitter-parsers.arduino (vimPlugins.nvim-treesitter-legacy-parsers.arduino)
- vimPlugins.nvim-treesitter-parsers.asm (vimPlugins.nvim-treesitter-legacy-parsers.asm)
- vimPlugins.nvim-treesitter-parsers.astro (vimPlugins.nvim-treesitter-legacy-parsers.astro)
- vimPlugins.nvim-treesitter-parsers.authzed (vimPlugins.nvim-treesitter-legacy-parsers.authzed)
- vimPlugins.nvim-treesitter-parsers.awk (vimPlugins.nvim-treesitter-legacy-parsers.awk)
- vimPlugins.nvim-treesitter-parsers.bash (vimPlugins.nvim-treesitter-legacy-parsers.bash)
- vimPlugins.nvim-treesitter-parsers.bass (vimPlugins.nvim-treesitter-legacy-parsers.bass)
- vimPlugins.nvim-treesitter-legacy-parsers.beancount
- vimPlugins.nvim-treesitter-parsers.bibtex (vimPlugins.nvim-treesitter-legacy-parsers.bibtex)
- vimPlugins.nvim-treesitter-parsers.bicep (vimPlugins.nvim-treesitter-legacy-parsers.bicep)
- vimPlugins.nvim-treesitter-parsers.bitbake (vimPlugins.nvim-treesitter-legacy-parsers.bitbake)
- vimPlugins.nvim-treesitter-legacy-parsers.blade
- vimPlugins.nvim-treesitter-legacy-parsers.blueprint
- vimPlugins.nvim-treesitter-parsers.bp (vimPlugins.nvim-treesitter-legacy-parsers.bp)
- vimPlugins.nvim-treesitter-parsers.brightscript (vimPlugins.nvim-treesitter-legacy-parsers.brightscript)
- vimPlugins.nvim-treesitter-parsers.c (vimPlugins.nvim-treesitter-legacy-parsers.c)
- vimPlugins.nvim-treesitter-legacy-parsers.c3
- vimPlugins.nvim-treesitter-legacy-parsers.c_sharp
- vimPlugins.nvim-treesitter-parsers.caddy (vimPlugins.nvim-treesitter-legacy-parsers.caddy)
- vimPlugins.nvim-treesitter-parsers.cairo (vimPlugins.nvim-treesitter-legacy-parsers.cairo)
- vimPlugins.nvim-treesitter-parsers.capnp (vimPlugins.nvim-treesitter-legacy-parsers.capnp)
- vimPlugins.nvim-treesitter-legacy-parsers.chatito
- vimPlugins.nvim-treesitter-parsers.circom (vimPlugins.nvim-treesitter-legacy-parsers.circom)
- vimPlugins.nvim-treesitter-parsers.clojure (vimPlugins.nvim-treesitter-legacy-parsers.clojure)
- vimPlugins.nvim-treesitter-parsers.cmake (vimPlugins.nvim-treesitter-legacy-parsers.cmake)
- vimPlugins.nvim-treesitter-legacy-parsers.comment
- vimPlugins.nvim-treesitter-parsers.commonlisp (vimPlugins.nvim-treesitter-legacy-parsers.commonlisp)
- vimPlugins.nvim-treesitter-parsers.cooklang (vimPlugins.nvim-treesitter-legacy-parsers.cooklang)
- vimPlugins.nvim-treesitter-parsers.corn (vimPlugins.nvim-treesitter-legacy-parsers.corn)
- vimPlugins.nvim-treesitter-parsers.cpon (vimPlugins.nvim-treesitter-legacy-parsers.cpon)
- vimPlugins.nvim-treesitter-parsers.cpp (vimPlugins.nvim-treesitter-legacy-parsers.cpp)
- vimPlugins.nvim-treesitter-parsers.css (vimPlugins.nvim-treesitter-legacy-parsers.css)
- vimPlugins.nvim-treesitter-parsers.csv (vimPlugins.nvim-treesitter-legacy-parsers.csv)
- vimPlugins.nvim-treesitter-parsers.cuda (vimPlugins.nvim-treesitter-legacy-parsers.cuda)
- vimPlugins.nvim-treesitter-parsers.cue (vimPlugins.nvim-treesitter-legacy-parsers.cue)
- vimPlugins.nvim-treesitter-parsers.cylc (vimPlugins.nvim-treesitter-legacy-parsers.cylc)
- vimPlugins.nvim-treesitter-parsers.d (vimPlugins.nvim-treesitter-legacy-parsers.d)
- vimPlugins.nvim-treesitter-parsers.dart (vimPlugins.nvim-treesitter-legacy-parsers.dart)
- vimPlugins.nvim-treesitter-legacy-parsers.desktop
- vimPlugins.nvim-treesitter-parsers.devicetree (vimPlugins.nvim-treesitter-legacy-parsers.devicetree)
- vimPlugins.nvim-treesitter-parsers.dhall (vimPlugins.nvim-treesitter-legacy-parsers.dhall)
- vimPlugins.nvim-treesitter-parsers.diff (vimPlugins.nvim-treesitter-legacy-parsers.diff)
- vimPlugins.nvim-treesitter-parsers.disassembly (vimPlugins.nvim-treesitter-legacy-parsers.disassembly)
- vimPlugins.nvim-treesitter-parsers.djot (vimPlugins.nvim-treesitter-legacy-parsers.djot)
- vimPlugins.nvim-treesitter-parsers.dockerfile (vimPlugins.nvim-treesitter-legacy-parsers.dockerfile)
- vimPlugins.nvim-treesitter-parsers.dot (vimPlugins.nvim-treesitter-legacy-parsers.dot)
- vimPlugins.nvim-treesitter-parsers.doxygen (vimPlugins.nvim-treesitter-legacy-parsers.doxygen)
- vimPlugins.nvim-treesitter-legacy-parsers.dtd
- vimPlugins.nvim-treesitter-parsers.earthfile (vimPlugins.nvim-treesitter-legacy-parsers.earthfile)
- vimPlugins.nvim-treesitter-parsers.ebnf (vimPlugins.nvim-treesitter-legacy-parsers.ebnf)
- vimPlugins.nvim-treesitter-legacy-parsers.editorconfig
- vimPlugins.nvim-treesitter-parsers.eds (vimPlugins.nvim-treesitter-legacy-parsers.eds)
- vimPlugins.nvim-treesitter-parsers.eex (vimPlugins.nvim-treesitter-legacy-parsers.eex)
- vimPlugins.nvim-treesitter-parsers.elixir (vimPlugins.nvim-treesitter-legacy-parsers.elixir)
- vimPlugins.nvim-treesitter-legacy-parsers.elm
- vimPlugins.nvim-treesitter-parsers.elsa (vimPlugins.nvim-treesitter-legacy-parsers.elsa)
- vimPlugins.nvim-treesitter-parsers.elvish (vimPlugins.nvim-treesitter-legacy-parsers.elvish)
- vimPlugins.nvim-treesitter-parsers.embedded_template (vimPlugins.nvim-treesitter-legacy-parsers.embedded_template)
- vimPlugins.nvim-treesitter-parsers.enforce (vimPlugins.nvim-treesitter-legacy-parsers.enforce)
- vimPlugins.nvim-treesitter-legacy-parsers.erlang
- vimPlugins.nvim-treesitter-parsers.facility (vimPlugins.nvim-treesitter-legacy-parsers.facility)
- vimPlugins.nvim-treesitter-parsers.faust (vimPlugins.nvim-treesitter-legacy-parsers.faust)
- vimPlugins.nvim-treesitter-legacy-parsers.fennel
- vimPlugins.nvim-treesitter-parsers.fidl (vimPlugins.nvim-treesitter-legacy-parsers.fidl)
- vimPlugins.nvim-treesitter-parsers.firrtl (vimPlugins.nvim-treesitter-legacy-parsers.firrtl)
- vimPlugins.nvim-treesitter-parsers.fish (vimPlugins.nvim-treesitter-legacy-parsers.fish)
- vimPlugins.nvim-treesitter-parsers.foam (vimPlugins.nvim-treesitter-legacy-parsers.foam)
- vimPlugins.nvim-treesitter-parsers.forth (vimPlugins.nvim-treesitter-legacy-parsers.forth)
- vimPlugins.nvim-treesitter-legacy-parsers.fortran
- vimPlugins.nvim-treesitter-parsers.fsh (vimPlugins.nvim-treesitter-legacy-parsers.fsh)
- vimPlugins.nvim-treesitter-parsers.fsharp (vimPlugins.nvim-treesitter-legacy-parsers.fsharp)
- vimPlugins.nvim-treesitter-parsers.func (vimPlugins.nvim-treesitter-legacy-parsers.func)
- vimPlugins.nvim-treesitter-legacy-parsers.fusion
- vimPlugins.nvim-treesitter-parsers.gap (vimPlugins.nvim-treesitter-legacy-parsers.gap)
- vimPlugins.nvim-treesitter-parsers.gaptst (vimPlugins.nvim-treesitter-legacy-parsers.gaptst)
- vimPlugins.nvim-treesitter-legacy-parsers.gdscript
- vimPlugins.nvim-treesitter-legacy-parsers.gdshader
- vimPlugins.nvim-treesitter-parsers.git_config (vimPlugins.nvim-treesitter-legacy-parsers.git_config)
- vimPlugins.nvim-treesitter-parsers.git_rebase (vimPlugins.nvim-treesitter-legacy-parsers.git_rebase)
- vimPlugins.nvim-treesitter-parsers.gitattributes (vimPlugins.nvim-treesitter-legacy-parsers.gitattributes)
- vimPlugins.nvim-treesitter-parsers.gitcommit (vimPlugins.nvim-treesitter-legacy-parsers.gitcommit)
- vimPlugins.nvim-treesitter-parsers.gitignore (vimPlugins.nvim-treesitter-legacy-parsers.gitignore)
- vimPlugins.nvim-treesitter-legacy-parsers.gleam
- vimPlugins.nvim-treesitter-legacy-parsers.glimmer
- vimPlugins.nvim-treesitter-parsers.glimmer_javascript (vimPlugins.nvim-treesitter-legacy-parsers.glimmer_javascript)
- vimPlugins.nvim-treesitter-parsers.glimmer_typescript (vimPlugins.nvim-treesitter-legacy-parsers.glimmer_typescript)
- vimPlugins.nvim-treesitter-parsers.glsl (vimPlugins.nvim-treesitter-legacy-parsers.glsl)
- vimPlugins.nvim-treesitter-parsers.gn (vimPlugins.nvim-treesitter-legacy-parsers.gn)
- vimPlugins.nvim-treesitter-parsers.gnuplot (vimPlugins.nvim-treesitter-legacy-parsers.gnuplot)
- vimPlugins.nvim-treesitter-parsers.go (vimPlugins.nvim-treesitter-legacy-parsers.go)
- vimPlugins.nvim-treesitter-parsers.goctl (vimPlugins.nvim-treesitter-legacy-parsers.goctl)
- vimPlugins.nvim-treesitter-parsers.godot_resource (vimPlugins.nvim-treesitter-legacy-parsers.godot_resource)
- vimPlugins.nvim-treesitter-parsers.gomod (vimPlugins.nvim-treesitter-legacy-parsers.gomod)
- vimPlugins.nvim-treesitter-parsers.gosum (vimPlugins.nvim-treesitter-legacy-parsers.gosum)
- vimPlugins.nvim-treesitter-legacy-parsers.gotmpl
- vimPlugins.nvim-treesitter-parsers.gowork (vimPlugins.nvim-treesitter-legacy-parsers.gowork)
- vimPlugins.nvim-treesitter-parsers.gpg (vimPlugins.nvim-treesitter-legacy-parsers.gpg)
- vimPlugins.nvim-treesitter-parsers.graphql (vimPlugins.nvim-treesitter-legacy-parsers.graphql)
- vimPlugins.nvim-treesitter-parsers.gren (vimPlugins.nvim-treesitter-legacy-parsers.gren)
- vimPlugins.nvim-treesitter-parsers.groovy (vimPlugins.nvim-treesitter-legacy-parsers.groovy)
- vimPlugins.nvim-treesitter-parsers.groq (vimPlugins.nvim-treesitter-legacy-parsers.groq)
- vimPlugins.nvim-treesitter-parsers.gstlaunch (vimPlugins.nvim-treesitter-legacy-parsers.gstlaunch)
- vimPlugins.nvim-treesitter-parsers.hack (vimPlugins.nvim-treesitter-legacy-parsers.hack)
- vimPlugins.nvim-treesitter-parsers.hare (vimPlugins.nvim-treesitter-legacy-parsers.hare)
- vimPlugins.nvim-treesitter-parsers.haskell (vimPlugins.nvim-treesitter-legacy-parsers.haskell)
- vimPlugins.nvim-treesitter-parsers.haskell_persistent (vimPlugins.nvim-treesitter-legacy-parsers.haskell_persistent)
- vimPlugins.nvim-treesitter-legacy-parsers.hcl
- vimPlugins.nvim-treesitter-parsers.heex (vimPlugins.nvim-treesitter-legacy-parsers.heex)
- vimPlugins.nvim-treesitter-legacy-parsers.helm
- vimPlugins.nvim-treesitter-parsers.hjson (vimPlugins.nvim-treesitter-legacy-parsers.hjson)
- vimPlugins.nvim-treesitter-parsers.hlsl (vimPlugins.nvim-treesitter-legacy-parsers.hlsl)
- vimPlugins.nvim-treesitter-parsers.hlsplaylist (vimPlugins.nvim-treesitter-legacy-parsers.hlsplaylist)
- vimPlugins.nvim-treesitter-parsers.hocon (vimPlugins.nvim-treesitter-legacy-parsers.hocon)
- vimPlugins.nvim-treesitter-parsers.hoon (vimPlugins.nvim-treesitter-legacy-parsers.hoon)
- vimPlugins.nvim-treesitter-parsers.html (vimPlugins.nvim-treesitter-legacy-parsers.html)
- vimPlugins.nvim-treesitter-parsers.htmldjango (vimPlugins.nvim-treesitter-legacy-parsers.htmldjango)
- vimPlugins.nvim-treesitter-parsers.http (vimPlugins.nvim-treesitter-legacy-parsers.http)
- vimPlugins.nvim-treesitter-parsers.hurl (vimPlugins.nvim-treesitter-legacy-parsers.hurl)
- vimPlugins.nvim-treesitter-parsers.hyprlang (vimPlugins.nvim-treesitter-legacy-parsers.hyprlang)
- vimPlugins.nvim-treesitter-legacy-parsers.idl
- vimPlugins.nvim-treesitter-parsers.idris (vimPlugins.nvim-treesitter-legacy-parsers.idris)
- vimPlugins.nvim-treesitter-parsers.ini (vimPlugins.nvim-treesitter-legacy-parsers.ini)
- vimPlugins.nvim-treesitter-legacy-parsers.inko
- vimPlugins.nvim-treesitter-parsers.ispc (vimPlugins.nvim-treesitter-legacy-parsers.ispc)
- vimPlugins.nvim-treesitter-parsers.janet_simple (vimPlugins.nvim-treesitter-legacy-parsers.janet_simple)
- vimPlugins.nvim-treesitter-parsers.java (vimPlugins.nvim-treesitter-legacy-parsers.java)
- vimPlugins.nvim-treesitter-legacy-parsers.javadoc
- vimPlugins.nvim-treesitter-parsers.javascript (vimPlugins.nvim-treesitter-legacy-parsers.javascript)
- vimPlugins.nvim-treesitter-parsers.jinja (vimPlugins.nvim-treesitter-legacy-parsers.jinja)
- vimPlugins.nvim-treesitter-parsers.jinja_inline (vimPlugins.nvim-treesitter-legacy-parsers.jinja_inline)
- vimPlugins.nvim-treesitter-parsers.jq (vimPlugins.nvim-treesitter-legacy-parsers.jq)
- vimPlugins.nvim-treesitter-parsers.jsdoc (vimPlugins.nvim-treesitter-legacy-parsers.jsdoc)
- vimPlugins.nvim-treesitter-parsers.json (vimPlugins.nvim-treesitter-legacy-parsers.json)
- vimPlugins.nvim-treesitter-parsers.json5 (vimPlugins.nvim-treesitter-legacy-parsers.json5)
- vimPlugins.nvim-treesitter-legacy-parsers.jsonc
- vimPlugins.nvim-treesitter-parsers.jsonnet (vimPlugins.nvim-treesitter-legacy-parsers.jsonnet)
- vimPlugins.nvim-treesitter-legacy-parsers.julia
- vimPlugins.nvim-treesitter-legacy-parsers.just
- vimPlugins.nvim-treesitter-parsers.kcl (vimPlugins.nvim-treesitter-legacy-parsers.kcl)
- vimPlugins.nvim-treesitter-parsers.kconfig (vimPlugins.nvim-treesitter-legacy-parsers.kconfig)
- vimPlugins.nvim-treesitter-parsers.kdl (vimPlugins.nvim-treesitter-legacy-parsers.kdl)
- vimPlugins.nvim-treesitter-legacy-parsers.kitty
- vimPlugins.nvim-treesitter-parsers.kotlin (vimPlugins.nvim-treesitter-legacy-parsers.kotlin)
- vimPlugins.nvim-treesitter-legacy-parsers.koto
- vimPlugins.nvim-treesitter-parsers.kusto (vimPlugins.nvim-treesitter-legacy-parsers.kusto)
- vimPlugins.nvim-treesitter-legacy-parsers.lalrpop
- vimPlugins.nvim-treesitter-legacy-parsers.latex
- vimPlugins.nvim-treesitter-parsers.ledger (vimPlugins.nvim-treesitter-legacy-parsers.ledger)
- vimPlugins.nvim-treesitter-parsers.leo (vimPlugins.nvim-treesitter-legacy-parsers.leo)
- vimPlugins.nvim-treesitter-parsers.linkerscript (vimPlugins.nvim-treesitter-legacy-parsers.linkerscript)
- vimPlugins.nvim-treesitter-parsers.liquid (vimPlugins.nvim-treesitter-legacy-parsers.liquid)
- vimPlugins.nvim-treesitter-legacy-parsers.liquidsoap
- vimPlugins.nvim-treesitter-parsers.llvm (vimPlugins.nvim-treesitter-legacy-parsers.llvm)
- vimPlugins.nvim-treesitter-legacy-parsers.lua
- vimPlugins.nvim-treesitter-parsers.luadoc (vimPlugins.nvim-treesitter-legacy-parsers.luadoc)
- vimPlugins.nvim-treesitter-parsers.luap (vimPlugins.nvim-treesitter-legacy-parsers.luap)
- vimPlugins.nvim-treesitter-parsers.luau (vimPlugins.nvim-treesitter-legacy-parsers.luau)
- vimPlugins.nvim-treesitter-parsers.m68k (vimPlugins.nvim-treesitter-legacy-parsers.m68k)
- vimPlugins.nvim-treesitter-legacy-parsers.make
- vimPlugins.nvim-treesitter-legacy-parsers.markdown
- vimPlugins.nvim-treesitter-legacy-parsers.markdown_inline
- vimPlugins.nvim-treesitter-legacy-parsers.matlab
- vimPlugins.nvim-treesitter-parsers.menhir (vimPlugins.nvim-treesitter-legacy-parsers.menhir)
- vimPlugins.nvim-treesitter-parsers.mermaid (vimPlugins.nvim-treesitter-legacy-parsers.mermaid)
- vimPlugins.nvim-treesitter-legacy-parsers.meson
- vimPlugins.nvim-treesitter-legacy-parsers.mlir
- vimPlugins.nvim-treesitter-parsers.muttrc (vimPlugins.nvim-treesitter-legacy-parsers.muttrc)
- vimPlugins.nvim-treesitter-parsers.nasm (vimPlugins.nvim-treesitter-legacy-parsers.nasm)
- vimPlugins.nvim-treesitter-legacy-parsers.nginx
- vimPlugins.nvim-treesitter-legacy-parsers.nickel
- vimPlugins.nvim-treesitter-legacy-parsers.nim
- vimPlugins.nvim-treesitter-parsers.nim_format_string (vimPlugins.nvim-treesitter-legacy-parsers.nim_format_string)
- vimPlugins.nvim-treesitter-parsers.ninja (vimPlugins.nvim-treesitter-legacy-parsers.ninja)
- vimPlugins.nvim-treesitter-parsers.nix (vimPlugins.nvim-treesitter-legacy-parsers.nix)
- vimPlugins.nvim-treesitter-parsers.nqc (vimPlugins.nvim-treesitter-legacy-parsers.nqc)
- vimPlugins.nvim-treesitter-legacy-parsers.nu
- vimPlugins.nvim-treesitter-parsers.objc (vimPlugins.nvim-treesitter-legacy-parsers.objc)
- vimPlugins.nvim-treesitter-parsers.objdump (vimPlugins.nvim-treesitter-legacy-parsers.objdump)
- vimPlugins.nvim-treesitter-parsers.ocaml (vimPlugins.nvim-treesitter-legacy-parsers.ocaml)
- vimPlugins.nvim-treesitter-parsers.ocaml_interface (vimPlugins.nvim-treesitter-legacy-parsers.ocaml_interface)
- vimPlugins.nvim-treesitter-parsers.ocamllex (vimPlugins.nvim-treesitter-legacy-parsers.ocamllex)
- vimPlugins.nvim-treesitter-parsers.odin (vimPlugins.nvim-treesitter-legacy-parsers.odin)
- vimPlugins.nvim-treesitter-legacy-parsers.pascal
- vimPlugins.nvim-treesitter-parsers.passwd (vimPlugins.nvim-treesitter-legacy-parsers.passwd)
- vimPlugins.nvim-treesitter-parsers.pem (vimPlugins.nvim-treesitter-legacy-parsers.pem)
- vimPlugins.nvim-treesitter-parsers.perl (vimPlugins.nvim-treesitter-legacy-parsers.perl)
- vimPlugins.nvim-treesitter-legacy-parsers.php
- vimPlugins.nvim-treesitter-legacy-parsers.php_only
- vimPlugins.nvim-treesitter-legacy-parsers.phpdoc
- vimPlugins.nvim-treesitter-parsers.pioasm (vimPlugins.nvim-treesitter-legacy-parsers.pioasm)
- vimPlugins.nvim-treesitter-legacy-parsers.pkl
- vimPlugins.nvim-treesitter-parsers.po (vimPlugins.nvim-treesitter-legacy-parsers.po)
- vimPlugins.nvim-treesitter-parsers.pod (vimPlugins.nvim-treesitter-legacy-parsers.pod)
- vimPlugins.nvim-treesitter-parsers.poe_filter (vimPlugins.nvim-treesitter-legacy-parsers.poe_filter)
- vimPlugins.nvim-treesitter-parsers.pony (vimPlugins.nvim-treesitter-legacy-parsers.pony)
- vimPlugins.nvim-treesitter-legacy-parsers.powershell
- vimPlugins.nvim-treesitter-parsers.printf (vimPlugins.nvim-treesitter-legacy-parsers.printf)
- vimPlugins.nvim-treesitter-parsers.prisma (vimPlugins.nvim-treesitter-legacy-parsers.prisma)
- vimPlugins.nvim-treesitter-parsers.problog (vimPlugins.nvim-treesitter-legacy-parsers.problog)
- vimPlugins.nvim-treesitter-parsers.prolog (vimPlugins.nvim-treesitter-legacy-parsers.prolog)
- vimPlugins.nvim-treesitter-parsers.promql (vimPlugins.nvim-treesitter-legacy-parsers.promql)
- vimPlugins.nvim-treesitter-parsers.properties (vimPlugins.nvim-treesitter-legacy-parsers.properties)
- vimPlugins.nvim-treesitter-parsers.proto (vimPlugins.nvim-treesitter-legacy-parsers.proto)
- vimPlugins.nvim-treesitter-parsers.prql (vimPlugins.nvim-treesitter-legacy-parsers.prql)
- vimPlugins.nvim-treesitter-parsers.psv (vimPlugins.nvim-treesitter-legacy-parsers.psv)
- vimPlugins.nvim-treesitter-parsers.pug (vimPlugins.nvim-treesitter-legacy-parsers.pug)
- vimPlugins.nvim-treesitter-parsers.puppet (vimPlugins.nvim-treesitter-legacy-parsers.puppet)
- vimPlugins.nvim-treesitter-legacy-parsers.purescript
- vimPlugins.nvim-treesitter-parsers.pymanifest (vimPlugins.nvim-treesitter-legacy-parsers.pymanifest)
- vimPlugins.nvim-treesitter-legacy-parsers.python
- vimPlugins.nvim-treesitter-parsers.ql (vimPlugins.nvim-treesitter-legacy-parsers.ql)
- vimPlugins.nvim-treesitter-parsers.qmldir (vimPlugins.nvim-treesitter-legacy-parsers.qmldir)
- vimPlugins.nvim-treesitter-parsers.qmljs (vimPlugins.nvim-treesitter-legacy-parsers.qmljs)
- vimPlugins.nvim-treesitter-legacy-parsers.query
- vimPlugins.nvim-treesitter-parsers.r (vimPlugins.nvim-treesitter-legacy-parsers.r)
- vimPlugins.nvim-treesitter-legacy-parsers.racket
- vimPlugins.nvim-treesitter-parsers.ralph (vimPlugins.nvim-treesitter-legacy-parsers.ralph)
- vimPlugins.nvim-treesitter-parsers.rasi (vimPlugins.nvim-treesitter-legacy-parsers.rasi)
- vimPlugins.nvim-treesitter-parsers.razor (vimPlugins.nvim-treesitter-legacy-parsers.razor)
- vimPlugins.nvim-treesitter-parsers.rbs (vimPlugins.nvim-treesitter-legacy-parsers.rbs)
- vimPlugins.nvim-treesitter-parsers.re2c (vimPlugins.nvim-treesitter-legacy-parsers.re2c)
- vimPlugins.nvim-treesitter-parsers.readline (vimPlugins.nvim-treesitter-legacy-parsers.readline)
- vimPlugins.nvim-treesitter-parsers.regex (vimPlugins.nvim-treesitter-legacy-parsers.regex)
- vimPlugins.nvim-treesitter-legacy-parsers.rego
- vimPlugins.nvim-treesitter-parsers.requirements (vimPlugins.nvim-treesitter-legacy-parsers.requirements)
- vimPlugins.nvim-treesitter-legacy-parsers.rescript
- vimPlugins.nvim-treesitter-legacy-parsers.rifleconf
- vimPlugins.nvim-treesitter-parsers.rnoweb (vimPlugins.nvim-treesitter-legacy-parsers.rnoweb)
- vimPlugins.nvim-treesitter-parsers.robot (vimPlugins.nvim-treesitter-legacy-parsers.robot)
- vimPlugins.nvim-treesitter-legacy-parsers.robots
- vimPlugins.nvim-treesitter-parsers.roc (vimPlugins.nvim-treesitter-legacy-parsers.roc)
- vimPlugins.nvim-treesitter-parsers.ron (vimPlugins.nvim-treesitter-legacy-parsers.ron)
- vimPlugins.nvim-treesitter-parsers.rst (vimPlugins.nvim-treesitter-legacy-parsers.rst)
- vimPlugins.nvim-treesitter-parsers.ruby (vimPlugins.nvim-treesitter-legacy-parsers.ruby)
- vimPlugins.nvim-treesitter-parsers.runescript (vimPlugins.nvim-treesitter-legacy-parsers.runescript)
- vimPlugins.nvim-treesitter-parsers.rust (vimPlugins.nvim-treesitter-legacy-parsers.rust)
- vimPlugins.nvim-treesitter-parsers.scala (vimPlugins.nvim-treesitter-legacy-parsers.scala)
- vimPlugins.nvim-treesitter-parsers.scfg (vimPlugins.nvim-treesitter-legacy-parsers.scfg)
- vimPlugins.nvim-treesitter-legacy-parsers.scheme
- vimPlugins.nvim-treesitter-parsers.scss (vimPlugins.nvim-treesitter-legacy-parsers.scss)
- vimPlugins.nvim-treesitter-parsers.sflog (vimPlugins.nvim-treesitter-legacy-parsers.sflog)
- vimPlugins.nvim-treesitter-parsers.slang (vimPlugins.nvim-treesitter-legacy-parsers.slang)
- vimPlugins.nvim-treesitter-parsers.slim (vimPlugins.nvim-treesitter-legacy-parsers.slim)
- vimPlugins.nvim-treesitter-legacy-parsers.slint
- vimPlugins.nvim-treesitter-parsers.smali (vimPlugins.nvim-treesitter-legacy-parsers.smali)
- vimPlugins.nvim-treesitter-parsers.smithy (vimPlugins.nvim-treesitter-legacy-parsers.smithy)
- vimPlugins.nvim-treesitter-legacy-parsers.snakemake
- vimPlugins.nvim-treesitter-parsers.snl (vimPlugins.nvim-treesitter-legacy-parsers.snl)
- vimPlugins.nvim-treesitter-parsers.solidity (vimPlugins.nvim-treesitter-legacy-parsers.solidity)
- vimPlugins.nvim-treesitter-parsers.soql (vimPlugins.nvim-treesitter-legacy-parsers.soql)
- vimPlugins.nvim-treesitter-parsers.sosl (vimPlugins.nvim-treesitter-legacy-parsers.sosl)
- vimPlugins.nvim-treesitter-parsers.sourcepawn (vimPlugins.nvim-treesitter-legacy-parsers.sourcepawn)
- vimPlugins.nvim-treesitter-parsers.sparql (vimPlugins.nvim-treesitter-legacy-parsers.sparql)
- vimPlugins.nvim-treesitter-parsers.sproto (vimPlugins.nvim-treesitter-legacy-parsers.sproto)
- vimPlugins.nvim-treesitter-legacy-parsers.sql
- vimPlugins.nvim-treesitter-parsers.squirrel (vimPlugins.nvim-treesitter-legacy-parsers.squirrel)
- vimPlugins.nvim-treesitter-parsers.ssh_config (vimPlugins.nvim-treesitter-legacy-parsers.ssh_config)
- vimPlugins.nvim-treesitter-parsers.starlark (vimPlugins.nvim-treesitter-legacy-parsers.starlark)
- vimPlugins.nvim-treesitter-legacy-parsers.strace
- vimPlugins.nvim-treesitter-parsers.styled (vimPlugins.nvim-treesitter-legacy-parsers.styled)
- vimPlugins.nvim-treesitter-parsers.supercollider (vimPlugins.nvim-treesitter-legacy-parsers.supercollider)
- vimPlugins.nvim-treesitter-parsers.superhtml (vimPlugins.nvim-treesitter-legacy-parsers.superhtml)
- vimPlugins.nvim-treesitter-parsers.surface (vimPlugins.nvim-treesitter-legacy-parsers.surface)
- vimPlugins.nvim-treesitter-parsers.svelte (vimPlugins.nvim-treesitter-legacy-parsers.svelte)
- vimPlugins.nvim-treesitter-parsers.sway (vimPlugins.nvim-treesitter-legacy-parsers.sway)
- vimPlugins.nvim-treesitter-legacy-parsers.swift
- vimPlugins.nvim-treesitter-parsers.sxhkdrc (vimPlugins.nvim-treesitter-legacy-parsers.sxhkdrc)
- vimPlugins.nvim-treesitter-parsers.systemtap (vimPlugins.nvim-treesitter-legacy-parsers.systemtap)
- vimPlugins.nvim-treesitter-parsers.systemverilog (vimPlugins.nvim-treesitter-legacy-parsers.systemverilog)
- vimPlugins.nvim-treesitter-legacy-parsers.t32
- vimPlugins.nvim-treesitter-parsers.tablegen (vimPlugins.nvim-treesitter-legacy-parsers.tablegen)
- vimPlugins.nvim-treesitter-parsers.tact (vimPlugins.nvim-treesitter-legacy-parsers.tact)
- vimPlugins.nvim-treesitter-legacy-parsers.tcl
- vimPlugins.nvim-treesitter-parsers.teal (vimPlugins.nvim-treesitter-legacy-parsers.teal)
- vimPlugins.nvim-treesitter-legacy-parsers.templ
- vimPlugins.nvim-treesitter-legacy-parsers.tera
- vimPlugins.nvim-treesitter-legacy-parsers.terraform
- vimPlugins.nvim-treesitter-parsers.textproto (vimPlugins.nvim-treesitter-legacy-parsers.textproto)
- vimPlugins.nvim-treesitter-parsers.thrift (vimPlugins.nvim-treesitter-legacy-parsers.thrift)
- vimPlugins.nvim-treesitter-parsers.tiger (vimPlugins.nvim-treesitter-legacy-parsers.tiger)
- vimPlugins.nvim-treesitter-legacy-parsers.tlaplus
- vimPlugins.nvim-treesitter-legacy-parsers.tmux
- vimPlugins.nvim-treesitter-parsers.todotxt (vimPlugins.nvim-treesitter-legacy-parsers.todotxt)
- vimPlugins.nvim-treesitter-parsers.toml (vimPlugins.nvim-treesitter-legacy-parsers.toml)
- vimPlugins.nvim-treesitter-parsers.tsv (vimPlugins.nvim-treesitter-legacy-parsers.tsv)
- vimPlugins.nvim-treesitter-parsers.tsx (vimPlugins.nvim-treesitter-legacy-parsers.tsx)
- vimPlugins.nvim-treesitter-parsers.turtle (vimPlugins.nvim-treesitter-legacy-parsers.turtle)
- vimPlugins.nvim-treesitter-parsers.twig (vimPlugins.nvim-treesitter-legacy-parsers.twig)
- vimPlugins.nvim-treesitter-parsers.typescript (vimPlugins.nvim-treesitter-legacy-parsers.typescript)
- vimPlugins.nvim-treesitter-legacy-parsers.typespec
- vimPlugins.nvim-treesitter-legacy-parsers.typoscript
- vimPlugins.nvim-treesitter-parsers.typst (vimPlugins.nvim-treesitter-legacy-parsers.typst)
- vimPlugins.nvim-treesitter-parsers.udev (vimPlugins.nvim-treesitter-legacy-parsers.udev)
- vimPlugins.nvim-treesitter-parsers.ungrammar (vimPlugins.nvim-treesitter-legacy-parsers.ungrammar)
- vimPlugins.nvim-treesitter-parsers.unison (vimPlugins.nvim-treesitter-legacy-parsers.unison)
- vimPlugins.nvim-treesitter-parsers.usd (vimPlugins.nvim-treesitter-legacy-parsers.usd)
- vimPlugins.nvim-treesitter-parsers.uxntal (vimPlugins.nvim-treesitter-legacy-parsers.uxntal)
- vimPlugins.nvim-treesitter-legacy-parsers.v
- vimPlugins.nvim-treesitter-parsers.vala (vimPlugins.nvim-treesitter-legacy-parsers.vala)
- vimPlugins.nvim-treesitter-parsers.vento (vimPlugins.nvim-treesitter-legacy-parsers.vento)
- vimPlugins.nvim-treesitter-legacy-parsers.vhdl
- vimPlugins.nvim-treesitter-parsers.vhs (vimPlugins.nvim-treesitter-legacy-parsers.vhs)
- vimPlugins.nvim-treesitter-legacy-parsers.vim
- vimPlugins.nvim-treesitter-legacy-parsers.vimdoc
- vimPlugins.nvim-treesitter-parsers.vrl (vimPlugins.nvim-treesitter-legacy-parsers.vrl)
- vimPlugins.nvim-treesitter-parsers.vue (vimPlugins.nvim-treesitter-legacy-parsers.vue)
- vimPlugins.nvim-treesitter-parsers.wgsl (vimPlugins.nvim-treesitter-legacy-parsers.wgsl)
- vimPlugins.nvim-treesitter-parsers.wgsl_bevy (vimPlugins.nvim-treesitter-legacy-parsers.wgsl_bevy)
- vimPlugins.nvim-treesitter-parsers.wing (vimPlugins.nvim-treesitter-legacy-parsers.wing)
- vimPlugins.nvim-treesitter-legacy-parsers.wit
- vimPlugins.nvim-treesitter-parsers.wxml (vimPlugins.nvim-treesitter-legacy-parsers.wxml)
- vimPlugins.nvim-treesitter-parsers.xcompose (vimPlugins.nvim-treesitter-legacy-parsers.xcompose)
- vimPlugins.nvim-treesitter-legacy-parsers.xml
- vimPlugins.nvim-treesitter-legacy-parsers.xresources
- vimPlugins.nvim-treesitter-parsers.yaml (vimPlugins.nvim-treesitter-legacy-parsers.yaml)
- vimPlugins.nvim-treesitter-parsers.yang (vimPlugins.nvim-treesitter-legacy-parsers.yang)
- vimPlugins.nvim-treesitter-parsers.yuck (vimPlugins.nvim-treesitter-legacy-parsers.yuck)
- vimPlugins.nvim-treesitter-parsers.zathurarc (vimPlugins.nvim-treesitter-legacy-parsers.zathurarc)
- vimPlugins.nvim-treesitter-parsers.zig (vimPlugins.nvim-treesitter-legacy-parsers.zig)
- vimPlugins.nvim-treesitter-parsers.ziggy (vimPlugins.nvim-treesitter-legacy-parsers.ziggy)
- vimPlugins.nvim-treesitter-legacy-parsers.ziggy_schema
- vimPlugins.nvim-treesitter-legacy-parsers.zsh
- vimPlugins.nvim-treesitter-parsers.ada
- vimPlugins.nvim-treesitter-parsers.angular
- vimPlugins.nvim-treesitter-parsers.beancount
- vimPlugins.nvim-treesitter-parsers.blade
- vimPlugins.nvim-treesitter-parsers.bpftrace
- vimPlugins.nvim-treesitter-parsers.c3
- vimPlugins.nvim-treesitter-parsers.c_sharp
- vimPlugins.nvim-treesitter-parsers.chatito
- vimPlugins.nvim-treesitter-parsers.comment
- vimPlugins.nvim-treesitter-parsers.desktop
- vimPlugins.nvim-treesitter-parsers.dtd
- vimPlugins.nvim-treesitter-parsers.editorconfig
- vimPlugins.nvim-treesitter-parsers.elm
- vimPlugins.nvim-treesitter-parsers.erlang
- vimPlugins.nvim-treesitter-parsers.fennel
- vimPlugins.nvim-treesitter-parsers.fortran
- vimPlugins.nvim-treesitter-parsers.gdscript
- vimPlugins.nvim-treesitter-parsers.gdshader
- vimPlugins.nvim-treesitter-parsers.gleam
- vimPlugins.nvim-treesitter-parsers.glimmer
- vimPlugins.nvim-treesitter-parsers.gotmpl
- vimPlugins.nvim-treesitter-parsers.hcl
- vimPlugins.nvim-treesitter-parsers.helm
- vimPlugins.nvim-treesitter-parsers.idl
- vimPlugins.nvim-treesitter-parsers.inko
- vimPlugins.nvim-treesitter-parsers.javadoc
- vimPlugins.nvim-treesitter-parsers.julia
- vimPlugins.nvim-treesitter-parsers.just
- vimPlugins.nvim-treesitter-parsers.kitty
- vimPlugins.nvim-treesitter-parsers.kos
- vimPlugins.nvim-treesitter-parsers.koto
- vimPlugins.nvim-treesitter-parsers.lalrpop
- vimPlugins.nvim-treesitter-parsers.latex
- vimPlugins.nvim-treesitter-parsers.liquidsoap
- vimPlugins.nvim-treesitter-parsers.lua
- vimPlugins.nvim-treesitter-parsers.make
- vimPlugins.nvim-treesitter-parsers.markdown
- vimPlugins.nvim-treesitter-parsers.markdown_inline
- vimPlugins.nvim-treesitter-parsers.matlab
- vimPlugins.nvim-treesitter-parsers.meson
- vimPlugins.nvim-treesitter-parsers.mlir
- vimPlugins.nvim-treesitter-parsers.nginx
- vimPlugins.nvim-treesitter-parsers.nickel
- vimPlugins.nvim-treesitter-parsers.nim
- vimPlugins.nvim-treesitter-parsers.nu
- vimPlugins.nvim-treesitter-parsers.pascal
- vimPlugins.nvim-treesitter-parsers.php
- vimPlugins.nvim-treesitter-parsers.php_only
- vimPlugins.nvim-treesitter-parsers.phpdoc
- vimPlugins.nvim-treesitter-parsers.pkl
- vimPlugins.nvim-treesitter-parsers.powershell
- vimPlugins.nvim-treesitter-parsers.purescript
- vimPlugins.nvim-treesitter-parsers.python
- vimPlugins.nvim-treesitter-parsers.query
- vimPlugins.nvim-treesitter-parsers.racket
- vimPlugins.nvim-treesitter-parsers.rego
- vimPlugins.nvim-treesitter-parsers.rescript
- vimPlugins.nvim-treesitter-parsers.rifleconf
- vimPlugins.nvim-treesitter-parsers.robots_txt
- vimPlugins.nvim-treesitter-parsers.scheme
- vimPlugins.nvim-treesitter-parsers.slint
- vimPlugins.nvim-treesitter-parsers.snakemake
- vimPlugins.nvim-treesitter-parsers.sql
- vimPlugins.nvim-treesitter-parsers.strace
- vimPlugins.nvim-treesitter-parsers.swift
- vimPlugins.nvim-treesitter-parsers.t32
- vimPlugins.nvim-treesitter-parsers.tcl
- vimPlugins.nvim-treesitter-parsers.templ
- vimPlugins.nvim-treesitter-parsers.tera
- vimPlugins.nvim-treesitter-parsers.terraform
- vimPlugins.nvim-treesitter-parsers.tlaplus
- vimPlugins.nvim-treesitter-parsers.tmux
- vimPlugins.nvim-treesitter-parsers.typespec
- vimPlugins.nvim-treesitter-parsers.typoscript
- vimPlugins.nvim-treesitter-parsers.v
- vimPlugins.nvim-treesitter-parsers.vhdl
- vimPlugins.nvim-treesitter-parsers.vim
- vimPlugins.nvim-treesitter-parsers.vimdoc
- vimPlugins.nvim-treesitter-parsers.wit
- vimPlugins.nvim-treesitter-parsers.xml
- vimPlugins.nvim-treesitter-parsers.xresources
- vimPlugins.nvim-treesitter-parsers.ziggy_schema
- vimPlugins.nvim-treesitter-parsers.zsh
- vimPlugins.phpactor
- vimPlugins.rainbow-delimiters-nvim
- vimPlugins.rest-nvim
- vimPlugins.rtp-nvim
- vimPlugins.rustaceanvim
- vimPlugins.sg-nvim
- vimPlugins.skim
- vimPlugins.sniprun
- vimPlugins.sonarlint-nvim
- vimPlugins.statix
- vimPlugins.taskwarrior2
- vimPlugins.taskwarrior3
- vimPlugins.teamtype
- vimPlugins.tup
- vimPlugins.vectorcode-nvim
- vimPlugins.vim-clap
- vimPlugins.vim-stationeers-ic10-syntax
- vimPlugins.vim2nix
- vimPlugins.zig-vim
- vimPluginsUpdater
- vimacs

---

Error logs: `aarch64-darwin`

lua51Packages.rocks-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/3qkchzlq5adapgx5qv3ms0mjp7s9q1bc-source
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }</pre>

luajitPackages.rocks-nvim
<pre>(table: 0x0109f42df0) {
 *[arch] = &#x27;linux-x86_64&#x27;
  [external_deps_dirs] = {
    [1] = &#x27;/some/path&#x27; }
  [lua_version] = &#x27;5.1&#x27;
  [rocks_trees] = {
    [1] = {
      [name] = &#x27;rocks.nvim&#x27;
      [root] = &#x27;/nix/var/nix/builds/nix-build-luajit2.1-rocks.nvim-2.47.2-1.drv-0/b/nvim._nixbld12/Rq7Z7X/4&#x27; } } }
stack traceback:
	[C]: in function &#x27;throw&#x27;
	...2-luajit2.1-busted-2.3.0-1/share/lua/5.1/busted/core.lua:149: in function &#x27;error&#x27;
	...it2.1-luassert-1.9.0-1/share/lua/5.1/luassert/assert.lua:51: in function &#x27;same&#x27;
	spec/luarocks_config_spec.lua:24: in function &lt;spec/luarocks_config_spec.lua:4&gt;

stack traceback:
	...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function &lt;...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31&gt;

E5113: Error while calling lua chunk: [NULL]
Recursive import detected: /nix/var/nix/builds/nix-build-luajit2.1-rocks.nvim-2.47.2-1.drv-0/b/nvim._nixbld12/Rq7Z7X/1/rocks.toml</pre>
