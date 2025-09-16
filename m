From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix pkgsStatic build
Date: Tue, 16 Sep 2025 12:15:43 +0000
Message-ID: <443375.c3298376863@nixpkgs.nixlore.dev>
In-Reply-To: <443375@nixpkgs.nixlore.dev>
References: <443375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443375#issuecomment-3298376863
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443375 --package tree-sitter --package tree-sitter.tests --package pkgsStatic.tree-sitter`
Commit: `2b9bb8c6898a4d261f2c584556d309bbe7aa4632`

---
### `aarch64-linux`

  :white_check_mark: 130 packages built:

- pkgsStatic.tree-sitter
- tree-sitter
- tree-sitter.tests.builtGrammars.tree-sitter-bash
- tree-sitter.tests.builtGrammars.tree-sitter-beancount
- tree-sitter.tests.builtGrammars.tree-sitter-bibtex
- tree-sitter.tests.builtGrammars.tree-sitter-bitbake
- tree-sitter.tests.builtGrammars.tree-sitter-bqn
- tree-sitter.tests.builtGrammars.tree-sitter-c
- tree-sitter.tests.builtGrammars.tree-sitter-c-sharp
- tree-sitter.tests.builtGrammars.tree-sitter-clojure
- tree-sitter.tests.builtGrammars.tree-sitter-cmake
- tree-sitter.tests.builtGrammars.tree-sitter-comment
- tree-sitter.tests.builtGrammars.tree-sitter-commonlisp
- tree-sitter.tests.builtGrammars.tree-sitter-cpp
- tree-sitter.tests.builtGrammars.tree-sitter-crystal
- tree-sitter.tests.builtGrammars.tree-sitter-css
- tree-sitter.tests.builtGrammars.tree-sitter-cuda
- tree-sitter.tests.builtGrammars.tree-sitter-cue
- tree-sitter.tests.builtGrammars.tree-sitter-dart
- tree-sitter.tests.builtGrammars.tree-sitter-devicetree
- tree-sitter.tests.builtGrammars.tree-sitter-dockerfile
- tree-sitter.tests.builtGrammars.tree-sitter-dot
- tree-sitter.tests.builtGrammars.tree-sitter-earthfile
- tree-sitter.tests.builtGrammars.tree-sitter-eex
- tree-sitter.tests.builtGrammars.tree-sitter-elisp
- tree-sitter.tests.builtGrammars.tree-sitter-elixir
- tree-sitter.tests.builtGrammars.tree-sitter-elm
- tree-sitter.tests.builtGrammars.tree-sitter-embedded-template
- tree-sitter.tests.builtGrammars.tree-sitter-erlang
- tree-sitter.tests.builtGrammars.tree-sitter-factor
- tree-sitter.tests.builtGrammars.tree-sitter-fennel
- tree-sitter.tests.builtGrammars.tree-sitter-fish
- tree-sitter.tests.builtGrammars.tree-sitter-fortran
- tree-sitter.tests.builtGrammars.tree-sitter-gdscript
- tree-sitter.tests.builtGrammars.tree-sitter-gemini
- tree-sitter.tests.builtGrammars.tree-sitter-gleam
- tree-sitter.tests.builtGrammars.tree-sitter-glimmer
- tree-sitter.tests.builtGrammars.tree-sitter-glsl
- tree-sitter.tests.builtGrammars.tree-sitter-go
- tree-sitter.tests.builtGrammars.tree-sitter-go-template
- tree-sitter.tests.builtGrammars.tree-sitter-godot-resource
- tree-sitter.tests.builtGrammars.tree-sitter-gomod
- tree-sitter.tests.builtGrammars.tree-sitter-gowork
- tree-sitter.tests.builtGrammars.tree-sitter-graphql
- tree-sitter.tests.builtGrammars.tree-sitter-haskell
- tree-sitter.tests.builtGrammars.tree-sitter-hcl
- tree-sitter.tests.builtGrammars.tree-sitter-heex
- tree-sitter.tests.builtGrammars.tree-sitter-hjson
- tree-sitter.tests.builtGrammars.tree-sitter-html
- tree-sitter.tests.builtGrammars.tree-sitter-http
- tree-sitter.tests.builtGrammars.tree-sitter-hyprlang
- tree-sitter.tests.builtGrammars.tree-sitter-janet-simple
- tree-sitter.tests.builtGrammars.tree-sitter-java
- tree-sitter.tests.builtGrammars.tree-sitter-javascript
- tree-sitter.tests.builtGrammars.tree-sitter-jsdoc
- tree-sitter.tests.builtGrammars.tree-sitter-json
- tree-sitter.tests.builtGrammars.tree-sitter-json5
- tree-sitter.tests.builtGrammars.tree-sitter-jsonnet
- tree-sitter.tests.builtGrammars.tree-sitter-julia
- tree-sitter.tests.builtGrammars.tree-sitter-just
- tree-sitter.tests.builtGrammars.tree-sitter-kdl
- tree-sitter.tests.builtGrammars.tree-sitter-koka
- tree-sitter.tests.builtGrammars.tree-sitter-kotlin
- tree-sitter.tests.builtGrammars.tree-sitter-latex
- tree-sitter.tests.builtGrammars.tree-sitter-ledger
- tree-sitter.tests.builtGrammars.tree-sitter-llvm
- tree-sitter.tests.builtGrammars.tree-sitter-lua
- tree-sitter.tests.builtGrammars.tree-sitter-make
- tree-sitter.tests.builtGrammars.tree-sitter-markdown
- tree-sitter.tests.builtGrammars.tree-sitter-markdown-inline
- tree-sitter.tests.builtGrammars.tree-sitter-netlinx
- tree-sitter.tests.builtGrammars.tree-sitter-nickel
- tree-sitter.tests.builtGrammars.tree-sitter-nix
- tree-sitter.tests.builtGrammars.tree-sitter-norg
- tree-sitter.tests.builtGrammars.tree-sitter-norg-meta
- tree-sitter.tests.builtGrammars.tree-sitter-nu
- tree-sitter.tests.builtGrammars.tree-sitter-ocaml
- tree-sitter.tests.builtGrammars.tree-sitter-ocaml-interface
- tree-sitter.tests.builtGrammars.tree-sitter-org-nvim
- tree-sitter.tests.builtGrammars.tree-sitter-perl
- tree-sitter.tests.builtGrammars.tree-sitter-pgn
- tree-sitter.tests.builtGrammars.tree-sitter-php
- tree-sitter.tests.builtGrammars.tree-sitter-pioasm
- tree-sitter.tests.builtGrammars.tree-sitter-prisma
- tree-sitter.tests.builtGrammars.tree-sitter-proto
- tree-sitter.tests.builtGrammars.tree-sitter-pug
- tree-sitter.tests.builtGrammars.tree-sitter-python
- tree-sitter.tests.builtGrammars.tree-sitter-ql
- tree-sitter.tests.builtGrammars.tree-sitter-ql-dbscheme
- tree-sitter.tests.builtGrammars.tree-sitter-query
- tree-sitter.tests.builtGrammars.tree-sitter-r
- tree-sitter.tests.builtGrammars.tree-sitter-regex
- tree-sitter.tests.builtGrammars.tree-sitter-rego
- tree-sitter.tests.builtGrammars.tree-sitter-river
- tree-sitter.tests.builtGrammars.tree-sitter-rst
- tree-sitter.tests.builtGrammars.tree-sitter-ruby
- tree-sitter.tests.builtGrammars.tree-sitter-rust
- tree-sitter.tests.builtGrammars.tree-sitter-scala
- tree-sitter.tests.builtGrammars.tree-sitter-scheme
- tree-sitter.tests.builtGrammars.tree-sitter-scss
- tree-sitter.tests.builtGrammars.tree-sitter-smithy
- tree-sitter.tests.builtGrammars.tree-sitter-sml
- tree-sitter.tests.builtGrammars.tree-sitter-solidity
- tree-sitter.tests.builtGrammars.tree-sitter-sparql
- tree-sitter.tests.builtGrammars.tree-sitter-sql
- tree-sitter.tests.builtGrammars.tree-sitter-supercollider
- tree-sitter.tests.builtGrammars.tree-sitter-surface
- tree-sitter.tests.builtGrammars.tree-sitter-svelte
- tree-sitter.tests.builtGrammars.tree-sitter-talon
- tree-sitter.tests.builtGrammars.tree-sitter-templ
- tree-sitter.tests.builtGrammars.tree-sitter-tera
- tree-sitter.tests.builtGrammars.tree-sitter-tiger
- tree-sitter.tests.builtGrammars.tree-sitter-tlaplus
- tree-sitter.tests.builtGrammars.tree-sitter-toml
- tree-sitter.tests.builtGrammars.tree-sitter-tsq
- tree-sitter.tests.builtGrammars.tree-sitter-tsx
- tree-sitter.tests.builtGrammars.tree-sitter-turtle
- tree-sitter.tests.builtGrammars.tree-sitter-twig
- tree-sitter.tests.builtGrammars.tree-sitter-typescript
- tree-sitter.tests.builtGrammars.tree-sitter-typst
- tree-sitter.tests.builtGrammars.tree-sitter-uiua
- tree-sitter.tests.builtGrammars.tree-sitter-verilog
- tree-sitter.tests.builtGrammars.tree-sitter-vim
- tree-sitter.tests.builtGrammars.tree-sitter-vue
- tree-sitter.tests.builtGrammars.tree-sitter-wgsl
- tree-sitter.tests.builtGrammars.tree-sitter-wing
- tree-sitter.tests.builtGrammars.tree-sitter-yaml
- tree-sitter.tests.builtGrammars.tree-sitter-yang
- tree-sitter.tests.builtGrammars.tree-sitter-zig
- tree-sitter.tests.lunarvim

---

Edit: I wasn't really sure why ofborg encountered an error on aarch64, so i checked it on my end.
