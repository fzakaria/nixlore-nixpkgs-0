From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: 8.1.8 -> 8.2.2
Date: Fri, 03 Jul 2026 17:05:43 +0000
Message-ID: <537906.c4878215109@nixpkgs.nixlore.dev>
In-Reply-To: <537906@nixpkgs.nixlore.dev>
References: <537906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537906#issuecomment-4878215109
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537906`
Commit: `06e6617bd1113e399e85b87859c8c8cca073d302`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- peertube

---
### `aarch64-linux`

  :x: 1 package failed to build:

- peertube

---

peertube
<pre>node_modules/.pnpm/@babel+template@7.28.6/node_modules/@babel/template/node_modules/.bin/parser: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/esbuild@0.27.3/node_modules/esbuild/node_modules/.bin/esbuild: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/espree@10.4.0/node_modules/espree/node_modules/.bin/acorn: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/@npmcli+fs@5.0.0/node_modules/@npmcli/fs/node_modules/.bin/semver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/create-wdio@9.27.1_@types+node@20.19.39/node_modules/create-wdio/node_modules/.bin/ejs: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/create-wdio@9.27.1_@types+node@20.19.39/node_modules/create-wdio/node_modules/.bin/semver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/webtorrent@2.8.5_bare-url@2.4.3/node_modules/webtorrent/node_modules/.bin/mime: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/webtorrent@2.8.5_bare-url@2.4.3/node_modules/webtorrent/node_modules/.bin/parse-torrent: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/webtorrent@2.8.5_bare-url@2.4.3/node_modules/webtorrent/node_modules/.bin/create-torrent: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/webtorrent@2.8.5_bare-url@2.4.3/node_modules/webtorrent/node_modules/.bin/ucat: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/tsc-watch@7.2.0_typescript@6.0.3/node_modules/tsc-watch/node_modules/.bin/tsc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/tsc-watch@7.2.0_typescript@6.0.3/node_modules/tsc-watch/node_modules/.bin/tsserver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/tsc-watch@7.2.0_typescript@6.0.3/node_modules/tsc-watch/node_modules/.bin/ps-tree: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/npm-pick-manifest@11.0.3/node_modules/npm-pick-manifest/node_modules/.bin/semver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/eslint-plugin-promise@7.3.0_eslint@9.39.4_jiti@2.7.0_/node_modules/eslint-plugin-promise/node_modules/.bin/eslint: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/@eslint-community+eslint-utils@4.9.1_eslint@9.39.4_jiti@2.7.0_/node_modules/@eslint-community/eslint-utils/node_modules/.bin/eslint: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh&quot;
Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
/nix/store/xknwpg5yjxxsffmwdmpys269543wpdy5-stdenv-linux/setup: line 1768: npm: command not found</pre>

---

peertube
<pre>node_modules/.pnpm/@peertube+resolve-tspaths@0.8.14_typescript@6.0.3/node_modules/@peertube/resolve-tspaths/node_modules/.bin/tsserver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/@peertube+resolve-tspaths@0.8.14_typescript@6.0.3/node_modules/@peertube/resolve-tspaths/node_modules/.bin/tsc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/hyperid@3.3.0/node_modules/hyperid/node_modules/.bin/uuid: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/@angular+localize@21.2.11_@angular+compiler-cli@21.2.11_@angular+compiler@21.2.11_types_36cda237e1f80d6453c9824064861d76/node_modules/@angular/localize/node_modules/.bin/ng-xi18n: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/@angular+localize@21.2.11_@angular+compiler-cli@21.2.11_@angular+compiler@21.2.11_types_36cda237e1f80d6453c9824064861d76/node_modules/@angular/localize/node_modules/.bin/ngc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/@babel+generator@7.29.1/node_modules/@babel/generator/node_modules/.bin/parser: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/@babel+generator@7.29.1/node_modules/@babel/generator/node_modules/.bin/jsesc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/@aws-sdk+xml-builder@3.972.26/node_modules/@aws-sdk/xml-builder/node_modules/.bin/fxparser: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/depcheck@1.4.7/node_modules/depcheck/node_modules/.bin/semver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/depcheck@1.4.7/node_modules/depcheck/node_modules/.bin/js-yaml: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/depcheck@1.4.7/node_modules/depcheck/node_modules/.bin/json5: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/depcheck@1.4.7/node_modules/depcheck/node_modules/.bin/resolve: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/depcheck@1.4.7/node_modules/depcheck/node_modules/.bin/parser: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/normalize-package-data@6.0.2/node_modules/normalize-package-data/node_modules/.bin/semver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/@types+babel__template@7.4.4/node_modules/@types/babel__template/node_modules/.bin/parser: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/@misskey-dev+node-http-message-signatures@0.0.10/node_modules/@misskey-dev/node-http-message-signatures/node_modules/.bin/dumpASN1: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/sh&quot;
Finished pnpmConfigHook
configurePhase completed in 1 minutes 15 seconds
Running phase: buildPhase
/nix/store/kfk0f1b3imbn7ns2syvs90v941p6qf6m-stdenv-linux/setup: line 1768: npm: command not found</pre>
