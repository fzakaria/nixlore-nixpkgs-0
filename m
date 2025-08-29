From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.6.0 -> 24.7.0
Date: Fri, 29 Aug 2025 14:28:56 +0000
Message-ID: <437681.c3237232237@nixpkgs.nixlore.dev>
In-Reply-To: <437681@nixpkgs.nixlore.dev>
References: <437681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437681#issuecomment-3237232237
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437681`
Commit: `a546a8e027ffb1b4edbcbcfd92ec7f9c2ab12e18`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- mealie
- mealie.dist
- nodePackages_latest.joplin
- nodePackages_latest.keyoxide
- nodePackages_latest.vega-cli
- nodePackages_latest.vega-lite

  :white_check_mark: 148 packages built:

- corepack_24 (corepack_latest)
- github-runner
- nodePackages_latest.alex
- nodePackages_latest.audiosprite
- nodePackages_latest.awesome-lint
- nodePackages_latest.aws-cdk
- nodePackages_latest.bower
- nodePackages_latest.browser-sync
- nodePackages_latest.browserify
- nodePackages_latest.cdk8s-cli
- nodePackages_latest.cdktf-cli
- nodePackages_latest.clipboard-cli
- nodePackages_latest.coc-cmake
- nodePackages_latest.coc-docker
- nodePackages_latest.coc-emmet
- nodePackages_latest.coc-eslint
- nodePackages_latest.coc-explorer
- nodePackages_latest.coc-flutter
- nodePackages_latest.coc-git
- nodePackages_latest.coc-go
- nodePackages_latest.coc-haxe
- nodePackages_latest.coc-highlight
- nodePackages_latest.coc-html
- nodePackages_latest.coc-java
- nodePackages_latest.coc-jest
- nodePackages_latest.coc-json
- nodePackages_latest.coc-lists
- nodePackages_latest.coc-ltex
- nodePackages_latest.coc-markdownlint
- nodePackages_latest.coc-pairs
- nodePackages_latest.coc-prettier
- nodePackages_latest.coc-r-lsp
- nodePackages_latest.coc-rls
- nodePackages_latest.coc-rust-analyzer
- nodePackages_latest.coc-sh
- nodePackages_latest.coc-smartf
- nodePackages_latest.coc-snippets
- nodePackages_latest.coc-solargraph
- nodePackages_latest.coc-spell-checker
- nodePackages_latest.coc-sqlfluff
- nodePackages_latest.coc-stylelint
- nodePackages_latest.coc-sumneko-lua
- nodePackages_latest.coc-tabnine
- nodePackages_latest.coc-texlab
- nodePackages_latest.coc-tsserver
- nodePackages_latest.coc-ultisnips
- nodePackages_latest.coc-vetur
- nodePackages_latest.coc-vimlsp
- nodePackages_latest.coc-vimtex
- nodePackages_latest.coc-wxml
- nodePackages_latest.coc-yaml
- nodePackages_latest.coc-yank
- nodePackages_latest.code-theme-converter
- nodePackages_latest.conventional-changelog-cli
- nodePackages_latest.cpy-cli
- nodePackages_latest.create-cycle-app
- nodePackages_latest.cspell
- nodePackages_latest.csslint
- nodePackages_latest.dhcp
- nodePackages_latest.diff2html-cli
- nodePackages_latest.dotenv-vault
- nodePackages_latest.elasticdump
- nodePackages_latest.elm-oracle
- nodePackages_latest.emoj
- nodePackages_latest.emojione
- nodePackages_latest.esy
- nodePackages_latest.fast-cli
- nodePackages_latest.fauna-shell
- nodePackages_latest.fkill-cli
- nodePackages_latest.fleek-cli
- nodePackages_latest.forever
- nodePackages_latest.fx
- nodePackages_latest.gatsby-cli
- nodePackages_latest.grunt-cli
- nodePackages_latest.gulp
- nodePackages_latest.gulp-cli
- nodePackages_latest.he
- nodePackages_latest.hs-airdrop
- nodePackages_latest.imapnotify
- nodePackages_latest.js-beautify
- nodePackages_latest.js-yaml
- nodePackages_latest.jsdoc
- nodePackages_latest.jshint
- nodePackages_latest.json
- nodePackages_latest.json-diff
- nodePackages_latest.json-refs
- nodePackages_latest.json-server
- nodePackages_latest.jsonlint
- nodePackages_latest.jsonplaceholder
- nodePackages_latest.katex
- nodePackages_latest.lcov-result-merger
- nodePackages_latest.live-server
- nodePackages_latest.livedown
- nodePackages_latest.localtunnel
- nodePackages_latest.lua-fmt
- nodePackages_latest.madoko
- nodePackages_latest.makam
- nodePackages_latest.mastodon-bot
- nodePackages_latest.mathjax
- nodePackages_latest.meat
- nodePackages_latest.mocha
- nodePackages_latest.multi-file-swagger
- nodePackages_latest.nijs
- nodePackages_latest.node-gyp-build
- nodePackages_latest.node2nix
- nodejs_24 (nodePackages_latest.nodejs, nodejs_latest)
- nodejs_24.dev (nodePackages_latest.nodejs.dev, nodejs_latest.dev)
- nodejs_24.libv8 (nodePackages_latest.nodejs.libv8, nodejs_latest.libv8)
- nodePackages_latest.np
- nodePackages_latest.npm-merge-driver
- nodePackages_latest.nrm
- nodePackages_latest.parsoid
- nodePackages_latest.peerflix
- nodePackages_latest.peerflix-server
- nodePackages_latest.poor-mans-t-sql-formatter-cli
- nodePackages_latest.postcss
- nodePackages_latest.prebuild-install
- nodePackages_latest.pscid
- nodePackages_latest.pulp
- nodePackages_latest.purescript-language-server
- nodePackages_latest.purescript-psa
- nodePackages_latest.purs-tidy
- nodePackages_latest.purty
- nodePackages_latest.rimraf
- nodePackages_latest.rush
- nodePackages_latest.sass
- nodePackages_latest.semver
- nodePackages_latest.serve
- nodePackages_latest.sloc
- nodePackages_latest.smartdc
- nodePackages_latest.speed-test
- nodePackages_latest.svelte-check
- nodePackages_latest.tern
- nodePackages_latest.tiddlywiki
- nodePackages_latest.ts-node
- nodePackages_latest.tsun
- nodePackages_latest.ttf2eot
- nodePackages_latest.unified-language-server
- nodePackages_latest.uppy-companion
- nodePackages_latest.vercel
- nodePackages_latest.wavedrom-cli
- nodePackages_latest.webpack
- nodePackages_latest.wring
- nodejs-slim_24 (nodejs-slim_latest)
- nodejs-slim_24.dev (nodejs-slim_latest.dev)
- nodejs-slim_24.libv8 (nodejs-slim_latest.libv8)
- starkiller
- zipline

---

Error logs: `x86_64-linux`

mealie
<pre>SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:71: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:92: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:100: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:121: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:129: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:155: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:182: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:208: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:234: requires ldap service in github actions
SKIPPED [6] tests/unit_tests/test_recipe_parser.py:18: Long Running API Test - manually run when updating the parser
FAILED tests/integration_tests/test_spa.py::test_spa_serve_recipe_with_meta[True] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_serve_recipe_with_meta[False] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_serve_recipe_with_meta_invalid_data[True] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_serve_recipe_with_meta_invalid_data[False] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta[True-True] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta[True-False] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta[False-True] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta[False-False] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta_invalid_data - Failed: async def functions are not natively supported.
9 failed, 1170 passed, 18 skipped, 145 warnings in 150.04s (0:02:30)</pre>

nodePackages_latest.joplin
<pre>npm error gyp ERR! System Linux 6.12.41
npm error gyp ERR! command "/nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/bin/node" "/nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "build" "--fallback-to-build" "--update-binary" "--module=/nix/store/d46zpnnz1bznp319xsnrgylb2q8m5sa6-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release/canvas.node" "--module_name=canvas" "--module_path=/nix/store/d46zpnnz1bznp319xsnrgylb2q8m5sa6-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release" "--napi_version=10" "--node_abi_napi=napi" "--napi_build_version=0" "--node_napi_label=node-v137"
npm error gyp ERR! cwd /nix/store/d46zpnnz1bznp319xsnrgylb2q8m5sa6-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas
npm error gyp ERR! node -v v24.7.0
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute '/nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/bin/node /nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/store/d46zpnnz1bznp319xsnrgylb2q8m5sa6-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/store/d46zpnnz1bznp319xsnrgylb2q8m5sa6-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137' (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.<anonymous> (/nix/store/d46zpnnz1bznp319xsnrgylb2q8m5sa6-joplin-3.2.3/lib/node_modules/joplin/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:508:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:305:5)
npm error node-pre-gyp ERR! System Linux 6.12.41
npm error node-pre-gyp ERR! command "/nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/bin/node" "/nix/store/d46zpnnz1bznp319xsnrgylb2q8m5sa6-joplin-3.2.3/lib/node_modules/joplin/node_modules/.bin/node-pre-gyp" "install" "--fallback-to-build" "--update-binary"
npm error node-pre-gyp ERR! cwd /nix/store/d46zpnnz1bznp319xsnrgylb2q8m5sa6-joplin-3.2.3/lib/node_modules/joplin/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.7.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
|npm error A complete log of this run can be found in: /build/.npm/_logs/2025-08-29T14_26_43_589Z-debug-0.log
|</pre>

nodePackages_latest.keyoxide
<pre>npm error gyp ERR! System Linux 6.12.41
npm error gyp ERR! command "/nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/bin/node" "/nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "build" "--fallback-to-build" "--update-binary" "--module=/nix/store/lbxw1zf9r9viwgdbrizn111ggl622xpm-keyoxide-0.4.4/lib/node_modules/keyoxide/node_modules/canvas/build/Release/canvas.node" "--module_name=canvas" "--module_path=/nix/store/lbxw1zf9r9viwgdbrizn111ggl622xpm-keyoxide-0.4.4/lib/node_modules/keyoxide/node_modules/canvas/build/Release" "--napi_version=10" "--node_abi_napi=napi" "--napi_build_version=0" "--node_napi_label=node-v137"
npm error gyp ERR! cwd /nix/store/lbxw1zf9r9viwgdbrizn111ggl622xpm-keyoxide-0.4.4/lib/node_modules/keyoxide/node_modules/canvas
npm error gyp ERR! node -v v24.7.0
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute '/nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/bin/node /nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/store/lbxw1zf9r9viwgdbrizn111ggl622xpm-keyoxide-0.4.4/lib/node_modules/keyoxide/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/store/lbxw1zf9r9viwgdbrizn111ggl622xpm-keyoxide-0.4.4/lib/node_modules/keyoxide/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137' (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.<anonymous> (/nix/store/lbxw1zf9r9viwgdbrizn111ggl622xpm-keyoxide-0.4.4/lib/node_modules/keyoxide/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:508:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:305:5)
npm error node-pre-gyp ERR! System Linux 6.12.41
npm error node-pre-gyp ERR! command "/nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/bin/node" "/nix/store/lbxw1zf9r9viwgdbrizn111ggl622xpm-keyoxide-0.4.4/lib/node_modules/keyoxide/node_modules/.bin/node-pre-gyp" "install" "--fallback-to-build" "--update-binary"
npm error node-pre-gyp ERR! cwd /nix/store/lbxw1zf9r9viwgdbrizn111ggl622xpm-keyoxide-0.4.4/lib/node_modules/keyoxide/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.7.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
\npm error A complete log of this run can be found in: /build/.npm/_logs/2025-08-29T14_26_28_691Z-debug-0.log
\</pre>

nodePackages_latest.vega-cli
<pre>npm error gyp ERR! System Linux 6.12.41
npm error gyp ERR! command "/nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/bin/node" "/nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "build" "--fallback-to-build" "--update-binary" "--module=/nix/store/6r4j07yz6sphgg50qfxgl64l27ljr3rc-vega-cli-5.32.0/lib/node_modules/vega-cli/node_modules/canvas/build/Release/canvas.node" "--module_name=canvas" "--module_path=/nix/store/6r4j07yz6sphgg50qfxgl64l27ljr3rc-vega-cli-5.32.0/lib/node_modules/vega-cli/node_modules/canvas/build/Release" "--napi_version=10" "--node_abi_napi=napi" "--napi_build_version=0" "--node_napi_label=node-v137"
npm error gyp ERR! cwd /nix/store/6r4j07yz6sphgg50qfxgl64l27ljr3rc-vega-cli-5.32.0/lib/node_modules/vega-cli/node_modules/canvas
npm error gyp ERR! node -v v24.7.0
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute '/nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/bin/node /nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/store/6r4j07yz6sphgg50qfxgl64l27ljr3rc-vega-cli-5.32.0/lib/node_modules/vega-cli/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/store/6r4j07yz6sphgg50qfxgl64l27ljr3rc-vega-cli-5.32.0/lib/node_modules/vega-cli/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137' (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.<anonymous> (/nix/store/6r4j07yz6sphgg50qfxgl64l27ljr3rc-vega-cli-5.32.0/lib/node_modules/vega-cli/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:508:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:305:5)
npm error node-pre-gyp ERR! System Linux 6.12.41
npm error node-pre-gyp ERR! command "/nix/store/xspqdfh7j7g3l4gkxzfhr5qiqb4hj7iv-nodejs-24.7.0/bin/node" "/nix/store/6r4j07yz6sphgg50qfxgl64l27ljr3rc-vega-cli-5.32.0/lib/node_modules/vega-cli/node_modules/.bin/node-pre-gyp" "install" "--fallback-to-build" "--update-binary"
npm error node-pre-gyp ERR! cwd /nix/store/6r4j07yz6sphgg50qfxgl64l27ljr3rc-vega-cli-5.32.0/lib/node_modules/vega-cli/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.7.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
-npm error A complete log of this run can be found in: /build/.npm/_logs/2025-08-29T14_26_07_611Z-debug-0.log
-</pre>
