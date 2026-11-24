From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: fix build on darwin
Date: Tue, 24 Nov 2026 19:03:18 +0000
Message-ID: <592677.c7141528334@nixpkgs.nixlore.dev>
In-Reply-To: <592677@nixpkgs.nixlore.dev>
References: <592677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592677#issuecomment-7141528334
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 592677`
Commit: [`de60b9e0a5efd741b34d57ac1ee9136bc4478f27`](https://github.com/NixOS/nixpkgs/commit/de60b9e0a5efd741b34d57ac1ee9136bc4478f27) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de60b9e0a5efd741b34d57ac1ee9136bc4478f27..pull/592677/head))
Merge: [`e92338ddb3065315c432f58292c3bbe76ca31eff`](https://github.com/NixOS/nixpkgs/commit/e92338ddb3065315c432f58292c3bbe76ca31eff)

Triggered by @iedame (60272)
Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/45463277344/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 9 packages failed to build:

- plantuml
- plantuml-c4
- python313Packages.mkdocs-build-plantuml-plugin
- python313Packages.plantuml-markdown
- python313Packages.sphinxcontrib-plantuml
- python314Packages.mkdocs-build-plantuml-plugin
- python314Packages.plantuml-markdown
- python314Packages.sphinxcontrib-plantuml
- vscode-extensions.jebbs.plantuml
