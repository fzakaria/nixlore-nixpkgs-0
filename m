From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: update on 2026-07-23
Date: Sun, 26 Jul 2026 12:09:39 +0000
Message-ID: <545001.c5083402789@nixpkgs.nixlore.dev>
In-Reply-To: <545001@nixpkgs.nixlore.dev>
References: <545001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545001#issuecomment-5083402789
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · e6994d7d894f827e2a675e6bc5d2e1370f6132ea → d6a7bd5c7c96ea5e0b7b9eabc00b68710ca2789b

Expand this for a reproducible command.
```sh
npb --base e6994d7d894f827e2a675e6bc5d2e1370f6132ea --head 16db72fa758dc651be6e6a24ad64d16561521ec9 --patch 16db72fa758dc651be6e6a24ad64d16561521ec9...d6a7bd5c7c96ea5e0b7b9eabc00b68710ca2789b -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ❌ · 1 package
- `vimPlugins.avante-nvim`

✅ → ✅ · 65 packages
- `vimPlugins.SchemaStore-nvim`
- `vimPlugins.artio-nvim`
- `vimPlugins.bamboo-nvim`
- `vimPlugins.barbecue-nvim`
- `vimPlugins.base16-nvim`
- `vimPlugins.base46`
- `vimPlugins.coc-nvim`
- `vimPlugins.corePlugins`
- `vimPlugins.ddc-ui-pum`
- `vimPlugins.demicolon-nvim`
- `vimPlugins.easy-dotnet-nvim`
- `vimPlugins.efmls-configs-nvim`
- `vimPlugins.embark-vim`
- `vimPlugins.go-nvim`
- `vimPlugins.gruber-darker-nvim`
- `vimPlugins.guihua-lua`
- `vimPlugins.idris2-nvim`
- `vimPlugins.indent-tools-nvim`
- `vimPlugins.intellitab-nvim`
- `vimPlugins.lazy-lsp-nvim`
- `vimPlugins.lspcontainers-nvim`
- `vimPlugins.mason-lspconfig-nvim`
- `vimPlugins.neoconf-nvim`
- `vimPlugins.neogit`
- `vimPlugins.neotest-golang`
- `vimPlugins.nlsp-settings-nvim`
- `vimPlugins.nvchad-ui`
- `vimPlugins.nvchad`
- `vimPlugins.nvim-java-core`
- `vimPlugins.nvim-java-dap`
- `vimPlugins.nvim-java-refactor`
- `vimPlugins.nvim-java-test`
- `vimPlugins.nvim-java`
- `vimPlugins.nvim-k8s-crd`
- `vimPlugins.nvim-lspconfig`
- `vimPlugins.nvim-navbuddy`
- `vimPlugins.nvim-navic`
- `vimPlugins.nvim-test`
- `vimPlugins.nvim-treesitter-textobjects`
- `vimPlugins.nvim-treesitter.tests.check-queries`
- `vimPlugins.nvim-treesitter`
- `vimPlugins.nvim-vtsls`
- `vimPlugins.octo-nvim`
- `vimPlugins.otter-nvim`
- `vimPlugins.parrot-nvim`
- `vimPlugins.pum-vim`
- `vimPlugins.quarto-nvim`
- `vimPlugins.roslyn-nvim`
- `vimPlugins.rust-tools-nvim`
- `vimPlugins.rzls-nvim`
- `vimPlugins.smart-splits-nvim`
- `vimPlugins.tinted-nvim`
- `vimPlugins.tinted-vim`
- `vimPlugins.treesitter-modules-nvim`
- `vimPlugins.typescript-tools-nvim`
- `vimPlugins.vim-gitgutter`
- `vimPlugins.vim-grepper`
- `vimPlugins.vim-habamax`
- `vimPlugins.vim-ps1`
- `vimPlugins.vim-xkbswitch`
- `vimPlugins.vimtex`
- `vimPlugins.yaml-companion-nvim`
- `vimPlugins.yaml-schema-detect-nvim`
- `vimPlugins.yanky-nvim`
- `vimPlugins.zk-nvim`

### `aarch64-linux`

✅ → ✅ · 66 packages
- `vimPlugins.SchemaStore-nvim`
- `vimPlugins.artio-nvim`
- `vimPlugins.avante-nvim`
- `vimPlugins.bamboo-nvim`
- `vimPlugins.barbecue-nvim`
- `vimPlugins.base16-nvim`
- `vimPlugins.base46`
- `vimPlugins.coc-nvim`
- `vimPlugins.corePlugins`
- `vimPlugins.ddc-ui-pum`
- `vimPlugins.demicolon-nvim`
- `vimPlugins.easy-dotnet-nvim`
- `vimPlugins.efmls-configs-nvim`
- `vimPlugins.embark-vim`
- `vimPlugins.go-nvim`
- `vimPlugins.gruber-darker-nvim`
- `vimPlugins.guihua-lua`
- `vimPlugins.idris2-nvim`
- `vimPlugins.indent-tools-nvim`
- `vimPlugins.intellitab-nvim`
- `vimPlugins.lazy-lsp-nvim`
- `vimPlugins.lspcontainers-nvim`
- `vimPlugins.mason-lspconfig-nvim`
- `vimPlugins.neoconf-nvim`
- `vimPlugins.neogit`
- `vimPlugins.neotest-golang`
- `vimPlugins.nlsp-settings-nvim`
- `vimPlugins.nvchad-ui`
- `vimPlugins.nvchad`
- `vimPlugins.nvim-java-core`
- `vimPlugins.nvim-java-dap`
- `vimPlugins.nvim-java-refactor`
- `vimPlugins.nvim-java-test`
- `vimPlugins.nvim-java`
- `vimPlugins.nvim-k8s-crd`
- `vimPlugins.nvim-lspconfig`
- `vimPlugins.nvim-navbuddy`
- `vimPlugins.nvim-navic`
- `vimPlugins.nvim-test`
- `vimPlugins.nvim-treesitter-textobjects`
- `vimPlugins.nvim-treesitter.tests.check-queries`
- `vimPlugins.nvim-treesitter`
- `vimPlugins.nvim-vtsls`
- `vimPlugins.octo-nvim`
- `vimPlugins.otter-nvim`
- `vimPlugins.parrot-nvim`
- `vimPlugins.pum-vim`
- `vimPlugins.quarto-nvim`
- `vimPlugins.roslyn-nvim`
- `vimPlugins.rust-tools-nvim`
- `vimPlugins.rzls-nvim`
- `vimPlugins.smart-splits-nvim`
- `vimPlugins.tinted-nvim`
- `vimPlugins.tinted-vim`
- `vimPlugins.treesitter-modules-nvim`
- `vimPlugins.typescript-tools-nvim`
- `vimPlugins.vim-gitgutter`
- `vimPlugins.vim-grepper`
- `vimPlugins.vim-habamax`
- `vimPlugins.vim-ps1`
- `vimPlugins.vim-xkbswitch`
- `vimPlugins.vimtex`
- `vimPlugins.yaml-companion-nvim`
- `vimPlugins.yaml-schema-detect-nvim`
- `vimPlugins.yanky-nvim`
- `vimPlugins.zk-nvim`

### `aarch64-darwin`

✅ → ✅ · 65 packages
- `vimPlugins.SchemaStore-nvim`
- `vimPlugins.artio-nvim`
- `vimPlugins.avante-nvim`
- `vimPlugins.bamboo-nvim`
- `vimPlugins.barbecue-nvim`
- `vimPlugins.base16-nvim`
- `vimPlugins.base46`
- `vimPlugins.coc-nvim`
- `vimPlugins.corePlugins`
- `vimPlugins.ddc-ui-pum`
- `vimPlugins.demicolon-nvim`
- `vimPlugins.easy-dotnet-nvim`
- `vimPlugins.efmls-configs-nvim`
- `vimPlugins.embark-vim`
- `vimPlugins.go-nvim`
- `vimPlugins.gruber-darker-nvim`
- `vimPlugins.guihua-lua`
- `vimPlugins.idris2-nvim`
- `vimPlugins.indent-tools-nvim`
- `vimPlugins.intellitab-nvim`
- `vimPlugins.lazy-lsp-nvim`
- `vimPlugins.lspcontainers-nvim`
- `vimPlugins.mason-lspconfig-nvim`
- `vimPlugins.neoconf-nvim`
- `vimPlugins.neogit`
- `vimPlugins.neotest-golang`
- `vimPlugins.nlsp-settings-nvim`
- `vimPlugins.nvchad-ui`
- `vimPlugins.nvchad`
- `vimPlugins.nvim-java-core`
- `vimPlugins.nvim-java-dap`
- `vimPlugins.nvim-java-refactor`
- `vimPlugins.nvim-java-test`
- `vimPlugins.nvim-java`
- `vimPlugins.nvim-k8s-crd`
- `vimPlugins.nvim-lspconfig`
- `vimPlugins.nvim-navbuddy`
- `vimPlugins.nvim-navic`
- `vimPlugins.nvim-test`
- `vimPlugins.nvim-treesitter-textobjects`
- `vimPlugins.nvim-treesitter.tests.check-queries`
- `vimPlugins.nvim-treesitter`
- `vimPlugins.nvim-vtsls`
- `vimPlugins.octo-nvim`
- `vimPlugins.otter-nvim`
- `vimPlugins.parrot-nvim`
- `vimPlugins.pum-vim`
- `vimPlugins.quarto-nvim`
- `vimPlugins.roslyn-nvim`
- `vimPlugins.rust-tools-nvim`
- `vimPlugins.rzls-nvim`
- `vimPlugins.smart-splits-nvim`
- `vimPlugins.tinted-nvim`
- `vimPlugins.tinted-vim`
- `vimPlugins.treesitter-modules-nvim`
- `vimPlugins.typescript-tools-nvim`
- `vimPlugins.vim-gitgutter`
- `vimPlugins.vim-grepper`
- `vimPlugins.vim-habamax`
- `vimPlugins.vim-ps1`
- `vimPlugins.vimtex`
- `vimPlugins.yaml-companion-nvim`
- `vimPlugins.yaml-schema-detect-nvim`
- `vimPlugins.yanky-nvim`
- `vimPlugins.zk-nvim`
