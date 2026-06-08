From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-require-check-hook: remove `$out` from `rtp`
Date: Mon, 08 Jun 2026 22:14:41 +0000
Message-ID: <529637.c4654013007@nixpkgs.nixlore.dev>
In-Reply-To: <529637@nixpkgs.nixlore.dev>
References: <529637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529637#issuecomment-4654013007
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529637 --package neovim.tests`
Commit: `bb1e73bf6f4e59616522159d3485d0502b94b884`

---
### `x86_64-linux`

  :white_check_mark: 47 packages built:

- neovim.tests.autoconfigure
- neovim.tests.autowrap_runtime_deps
- neovim.tests.can_load_lua_config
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
- neovim.tests.nvim_require_check_ignores_test_modules
- neovim.tests.nvim_require_check_lua_module
- neovim.tests.nvim_require_check_neovim_plugin
- neovim.tests.nvim_require_check_passthru_lua_module
- neovim.tests.nvim_require_check_rtp_no_duplicate
- neovim.tests.nvim_singlelines
- neovim.tests.nvim_via_override
- neovim.tests.nvim_via_override-test
- neovim.tests.nvim_with_aliases
- neovim.tests.nvim_with_autoconfigure
- neovim.tests.nvim_with_ftplugin
- neovim.tests.nvim_with_gitsigns_plugin
- neovim.tests.nvim_with_lua_packages
- neovim.tests.nvim_with_no_pname_plugin
- neovim.tests.nvim_with_only_init_lua
- neovim.tests.nvim_with_opt_plugin
- neovim.tests.nvim_with_plug
- neovim.tests.nvim_with_plugins
- neovim.tests.nvim_with_rocks_nvim
- neovim.tests.nvim_with_runtimeDeps
- neovim.tests.passthruInitRc
- neovim.tests.rocks_install_plenary
- neovim.tests.run_nvim_with_ftplugin
- neovim.tests.run_nvim_with_no_pname_plugin
- neovim.tests.run_nvim_with_opt_plugin
- neovim.tests.run_nvim_with_plug
- neovim.tests.singlelinesconfig
- neovim.tests.test_nvim_with_remote_plugin
- neovim.tests.vim_empty_config

---
### `aarch64-linux`

  :white_check_mark: 47 packages built:

- neovim.tests.autoconfigure
- neovim.tests.autowrap_runtime_deps
- neovim.tests.can_load_lua_config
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
- neovim.tests.nvim_require_check_ignores_test_modules
- neovim.tests.nvim_require_check_lua_module
- neovim.tests.nvim_require_check_neovim_plugin
- neovim.tests.nvim_require_check_passthru_lua_module
- neovim.tests.nvim_require_check_rtp_no_duplicate
- neovim.tests.nvim_singlelines
- neovim.tests.nvim_via_override
- neovim.tests.nvim_via_override-test
- neovim.tests.nvim_with_aliases
- neovim.tests.nvim_with_autoconfigure
- neovim.tests.nvim_with_ftplugin
- neovim.tests.nvim_with_gitsigns_plugin
- neovim.tests.nvim_with_lua_packages
- neovim.tests.nvim_with_no_pname_plugin
- neovim.tests.nvim_with_only_init_lua
- neovim.tests.nvim_with_opt_plugin
- neovim.tests.nvim_with_plug
- neovim.tests.nvim_with_plugins
- neovim.tests.nvim_with_rocks_nvim
- neovim.tests.nvim_with_runtimeDeps
- neovim.tests.passthruInitRc
- neovim.tests.rocks_install_plenary
- neovim.tests.run_nvim_with_ftplugin
- neovim.tests.run_nvim_with_no_pname_plugin
- neovim.tests.run_nvim_with_opt_plugin
- neovim.tests.run_nvim_with_plug
- neovim.tests.singlelinesconfig
- neovim.tests.test_nvim_with_remote_plugin
- neovim.tests.vim_empty_config

---
### `x86_64-darwin`

  :white_check_mark: 47 packages built:

- neovim.tests.autoconfigure
- neovim.tests.autowrap_runtime_deps
- neovim.tests.can_load_lua_config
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
- neovim.tests.nvim_require_check_ignores_test_modules
- neovim.tests.nvim_require_check_lua_module
- neovim.tests.nvim_require_check_neovim_plugin
- neovim.tests.nvim_require_check_passthru_lua_module
- neovim.tests.nvim_require_check_rtp_no_duplicate
- neovim.tests.nvim_singlelines
- neovim.tests.nvim_via_override
- neovim.tests.nvim_via_override-test
- neovim.tests.nvim_with_aliases
- neovim.tests.nvim_with_autoconfigure
- neovim.tests.nvim_with_ftplugin
- neovim.tests.nvim_with_gitsigns_plugin
- neovim.tests.nvim_with_lua_packages
- neovim.tests.nvim_with_no_pname_plugin
- neovim.tests.nvim_with_only_init_lua
- neovim.tests.nvim_with_opt_plugin
- neovim.tests.nvim_with_plug
- neovim.tests.nvim_with_plugins
- neovim.tests.nvim_with_rocks_nvim
- neovim.tests.nvim_with_runtimeDeps
- neovim.tests.passthruInitRc
- neovim.tests.rocks_install_plenary
- neovim.tests.run_nvim_with_ftplugin
- neovim.tests.run_nvim_with_no_pname_plugin
- neovim.tests.run_nvim_with_opt_plugin
- neovim.tests.run_nvim_with_plug
- neovim.tests.singlelinesconfig
- neovim.tests.test_nvim_with_remote_plugin
- neovim.tests.vim_empty_config

---
### `aarch64-darwin`

  :white_check_mark: 47 packages built:

- neovim.tests.autoconfigure
- neovim.tests.autowrap_runtime_deps
- neovim.tests.can_load_lua_config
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
- neovim.tests.nvim_require_check_ignores_test_modules
- neovim.tests.nvim_require_check_lua_module
- neovim.tests.nvim_require_check_neovim_plugin
- neovim.tests.nvim_require_check_passthru_lua_module
- neovim.tests.nvim_require_check_rtp_no_duplicate
- neovim.tests.nvim_singlelines
- neovim.tests.nvim_via_override
- neovim.tests.nvim_via_override-test
- neovim.tests.nvim_with_aliases
- neovim.tests.nvim_with_autoconfigure
- neovim.tests.nvim_with_ftplugin
- neovim.tests.nvim_with_gitsigns_plugin
- neovim.tests.nvim_with_lua_packages
- neovim.tests.nvim_with_no_pname_plugin
- neovim.tests.nvim_with_only_init_lua
- neovim.tests.nvim_with_opt_plugin
- neovim.tests.nvim_with_plug
- neovim.tests.nvim_with_plugins
- neovim.tests.nvim_with_rocks_nvim
- neovim.tests.nvim_with_runtimeDeps
- neovim.tests.passthruInitRc
- neovim.tests.rocks_install_plenary
- neovim.tests.run_nvim_with_ftplugin
- neovim.tests.run_nvim_with_no_pname_plugin
- neovim.tests.run_nvim_with_opt_plugin
- neovim.tests.run_nvim_with_plug
- neovim.tests.singlelinesconfig
- neovim.tests.test_nvim_with_remote_plugin
- neovim.tests.vim_empty_config
