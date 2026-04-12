From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: enable treesitter tests
Date: Sun, 12 Apr 2026 22:10:20 +0000
Message-ID: <509368.c4232848701@nixpkgs.nixlore.dev>
In-Reply-To: <509368@nixpkgs.nixlore.dev>
References: <509368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509368#issuecomment-4232848701
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509368 --package neovim.tests --package neovim`
Commit: `1d4bf652382ffd11af62d7cff944aaa255736efe`

---
### `x86_64-linux`

  :white_check_mark: 40 packages built:

- neovim
- neovim.tests.autoconfigure
- neovim.tests.autowrap_runtime_deps
- neovim.tests.can_require_transitive_deps
- neovim.tests.checkAliases
- neovim.tests.checkForTags
- neovim.tests.checkForTagsLuaPackages
- neovim.tests.checkHelpLuaPackages
- neovim.tests.corePlugins
- neovim.tests.failed_check
- neovim.tests.force-nowrap
- neovim.tests.nmt
- neovim.tests.no_init_vim_file
- neovim.tests.nvim-with-luasnip
- neovim.tests.nvimDontWrap
- neovim.tests.nvimShouldntWrap
- neovim.tests.nvimWithLuaPackages
- neovim.tests.nvim_autowrap
- neovim.tests.nvim_singlelines
- neovim.tests.nvim_via_override
- neovim.tests.nvim_via_override-test
- neovim.tests.nvim_with_aliases
- neovim.tests.nvim_with_autoconfigure
- neovim.tests.nvim_with_ftplugin
- neovim.tests.nvim_with_gitsigns_plugin
- neovim.tests.nvim_with_lua_packages
- neovim.tests.nvim_with_only_init_lua
- neovim.tests.nvim_with_opt_plugin
- neovim.tests.nvim_with_plug
- neovim.tests.nvim_with_plugins
- neovim.tests.nvim_with_rocks_nvim
- neovim.tests.nvim_with_runtimeDeps
- neovim.tests.passthruInitRc
- neovim.tests.rocks_install_plenary
- neovim.tests.run_nvim_with_ftplugin
- neovim.tests.run_nvim_with_opt_plugin
- neovim.tests.run_nvim_with_plug
- neovim.tests.singlelinesconfig
- neovim.tests.test_nvim_with_remote_plugin
- neovim.tests.vim_empty_config

---
### `aarch64-linux`

  :white_check_mark: 40 packages built:

- neovim
- neovim.tests.autoconfigure
- neovim.tests.autowrap_runtime_deps
- neovim.tests.can_require_transitive_deps
- neovim.tests.checkAliases
- neovim.tests.checkForTags
- neovim.tests.checkForTagsLuaPackages
- neovim.tests.checkHelpLuaPackages
- neovim.tests.corePlugins
- neovim.tests.failed_check
- neovim.tests.force-nowrap
- neovim.tests.nmt
- neovim.tests.no_init_vim_file
- neovim.tests.nvim-with-luasnip
- neovim.tests.nvimDontWrap
- neovim.tests.nvimShouldntWrap
- neovim.tests.nvimWithLuaPackages
- neovim.tests.nvim_autowrap
- neovim.tests.nvim_singlelines
- neovim.tests.nvim_via_override
- neovim.tests.nvim_via_override-test
- neovim.tests.nvim_with_aliases
- neovim.tests.nvim_with_autoconfigure
- neovim.tests.nvim_with_ftplugin
- neovim.tests.nvim_with_gitsigns_plugin
- neovim.tests.nvim_with_lua_packages
- neovim.tests.nvim_with_only_init_lua
- neovim.tests.nvim_with_opt_plugin
- neovim.tests.nvim_with_plug
- neovim.tests.nvim_with_plugins
- neovim.tests.nvim_with_rocks_nvim
- neovim.tests.nvim_with_runtimeDeps
- neovim.tests.passthruInitRc
- neovim.tests.rocks_install_plenary
- neovim.tests.run_nvim_with_ftplugin
- neovim.tests.run_nvim_with_opt_plugin
- neovim.tests.run_nvim_with_plug
- neovim.tests.singlelinesconfig
- neovim.tests.test_nvim_with_remote_plugin
- neovim.tests.vim_empty_config

---
### `x86_64-darwin`

  :white_check_mark: 40 packages built:

- neovim
- neovim.tests.autoconfigure
- neovim.tests.autowrap_runtime_deps
- neovim.tests.can_require_transitive_deps
- neovim.tests.checkAliases
- neovim.tests.checkForTags
- neovim.tests.checkForTagsLuaPackages
- neovim.tests.checkHelpLuaPackages
- neovim.tests.corePlugins
- neovim.tests.failed_check
- neovim.tests.force-nowrap
- neovim.tests.nmt
- neovim.tests.no_init_vim_file
- neovim.tests.nvim-with-luasnip
- neovim.tests.nvimDontWrap
- neovim.tests.nvimShouldntWrap
- neovim.tests.nvimWithLuaPackages
- neovim.tests.nvim_autowrap
- neovim.tests.nvim_singlelines
- neovim.tests.nvim_via_override
- neovim.tests.nvim_via_override-test
- neovim.tests.nvim_with_aliases
- neovim.tests.nvim_with_autoconfigure
- neovim.tests.nvim_with_ftplugin
- neovim.tests.nvim_with_gitsigns_plugin
- neovim.tests.nvim_with_lua_packages
- neovim.tests.nvim_with_only_init_lua
- neovim.tests.nvim_with_opt_plugin
- neovim.tests.nvim_with_plug
- neovim.tests.nvim_with_plugins
- neovim.tests.nvim_with_rocks_nvim
- neovim.tests.nvim_with_runtimeDeps
- neovim.tests.passthruInitRc
- neovim.tests.rocks_install_plenary
- neovim.tests.run_nvim_with_ftplugin
- neovim.tests.run_nvim_with_opt_plugin
- neovim.tests.run_nvim_with_plug
- neovim.tests.singlelinesconfig
- neovim.tests.test_nvim_with_remote_plugin
- neovim.tests.vim_empty_config

---
### `aarch64-darwin`

  :white_check_mark: 40 packages built:

- neovim
- neovim.tests.autoconfigure
- neovim.tests.autowrap_runtime_deps
- neovim.tests.can_require_transitive_deps
- neovim.tests.checkAliases
- neovim.tests.checkForTags
- neovim.tests.checkForTagsLuaPackages
- neovim.tests.checkHelpLuaPackages
- neovim.tests.corePlugins
- neovim.tests.failed_check
- neovim.tests.force-nowrap
- neovim.tests.nmt
- neovim.tests.no_init_vim_file
- neovim.tests.nvim-with-luasnip
- neovim.tests.nvimDontWrap
- neovim.tests.nvimShouldntWrap
- neovim.tests.nvimWithLuaPackages
- neovim.tests.nvim_autowrap
- neovim.tests.nvim_singlelines
- neovim.tests.nvim_via_override
- neovim.tests.nvim_via_override-test
- neovim.tests.nvim_with_aliases
- neovim.tests.nvim_with_autoconfigure
- neovim.tests.nvim_with_ftplugin
- neovim.tests.nvim_with_gitsigns_plugin
- neovim.tests.nvim_with_lua_packages
- neovim.tests.nvim_with_only_init_lua
- neovim.tests.nvim_with_opt_plugin
- neovim.tests.nvim_with_plug
- neovim.tests.nvim_with_plugins
- neovim.tests.nvim_with_rocks_nvim
- neovim.tests.nvim_with_runtimeDeps
- neovim.tests.passthruInitRc
- neovim.tests.rocks_install_plenary
- neovim.tests.run_nvim_with_ftplugin
- neovim.tests.run_nvim_with_opt_plugin
- neovim.tests.run_nvim_with_plug
- neovim.tests.singlelinesconfig
- neovim.tests.test_nvim_with_remote_plugin
- neovim.tests.vim_empty_config
