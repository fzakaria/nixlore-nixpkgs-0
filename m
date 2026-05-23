From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx{Stable,Mainline}: add patch for CVE-2026-9256
Date: Sat, 23 May 2026 17:49:22 +0000
Message-ID: <523267.c4526119272@nixpkgs.nixlore.dev>
In-Reply-To: <523267@nixpkgs.nixlore.dev>
References: <523267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523267#issuecomment-4526119272
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523267`
Commit: [`ddda31615e8d649d9f955b6e87feb11ffe6427d0`](https://github.com/NixOS/nixpkgs/commit/ddda31615e8d649d9f955b6e87feb11ffe6427d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ddda31615e8d649d9f955b6e87feb11ffe6427d0..pull/523267/head))
Merge: [`72643a62436aba88d97cd8c245f9c33ea72e74f5`](https://github.com/NixOS/nixpkgs/commit/72643a62436aba88d97cd8c245f9c33ea72e74f5)

Logs: https://github.com/n0099/nixpkgs-review-gha/actions/runs/26339060802

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxShibboleth
- nginxShibboleth.doc
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.testers.lycheeLinkCheck.network

  :white_check_mark: 12 packages built:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxShibboleth
- nginxShibboleth.doc
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxShibboleth
- nginxShibboleth.doc
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxShibboleth
- nginxShibboleth.doc
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
