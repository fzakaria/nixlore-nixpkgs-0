From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] tree-sitter-grammars: unstable 2026-04-28 updates
Date: Tue, 28 Apr 2026 18:58:39 +0000
Message-ID: <514242.c4338220763@nixpkgs.nixlore.dev>
In-Reply-To: <514242@nixpkgs.nixlore.dev>
References: <514242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514242#issuecomment-4338220763
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks aciceri for the patch!

> `tree-sitter-git-rebase` failed to build for me (aarch64-darwin) with the error `jq: error: Could not open file tree-sitter.json: No such file or directory`.

Should be resolved now.

  nixpkgs-review
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514242`
Commit: [`45e86598778482376f35d5aa66d25bbcc17c508e`](https://github.com/NixOS/nixpkgs/commit/45e86598778482376f35d5aa66d25bbcc17c508e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45e86598778482376f35d5aa66d25bbcc17c508e..pull/514242/head))
Merge: [`a48eee50583650733b95c670097c80dc3333337e`](https://github.com/NixOS/nixpkgs/commit/a48eee50583650733b95c670097c80dc3333337e)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/25072215115

---
### `x86_64-linux`

  :white_check_mark: 89 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python313Packages.tree-sitter-grammars.tree-sitter-cel
- python313Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python313Packages.tree-sitter-grammars.tree-sitter-dart
- python313Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python313Packages.tree-sitter-grammars.tree-sitter-fga
- python313Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist
- python313Packages.tree-sitter-grammars.tree-sitter-groovy
- python313Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python313Packages.tree-sitter-grammars.tree-sitter-ledger
- python313Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python313Packages.tree-sitter-grammars.tree-sitter-llvm
- python313Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mail
- python313Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mojo
- python313Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python313Packages.tree-sitter-grammars.tree-sitter-nu
- python313Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python313Packages.tree-sitter-grammars.tree-sitter-razor
- python313Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python313Packages.tree-sitter-grammars.tree-sitter-rego
- python313Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python313Packages.tree-sitter-grammars.tree-sitter-slint
- python313Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-typespec
- python313Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python313Packages.tree-sitter-grammars.tree-sitter-vento
- python313Packages.tree-sitter-grammars.tree-sitter-vento.dist
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python314Packages.tree-sitter-grammars.tree-sitter-cel
- python314Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python314Packages.tree-sitter-grammars.tree-sitter-dart
- python314Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python314Packages.tree-sitter-grammars.tree-sitter-fga
- python314Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist
- python314Packages.tree-sitter-grammars.tree-sitter-groovy
- python314Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python314Packages.tree-sitter-grammars.tree-sitter-ledger
- python314Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python314Packages.tree-sitter-grammars.tree-sitter-llvm
- python314Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mail
- python314Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mojo
- python314Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python314Packages.tree-sitter-grammars.tree-sitter-nu
- python314Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python314Packages.tree-sitter-grammars.tree-sitter-razor
- python314Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python314Packages.tree-sitter-grammars.tree-sitter-rego
- python314Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python314Packages.tree-sitter-grammars.tree-sitter-slint
- python314Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-typespec
- python314Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python314Packages.tree-sitter-grammars.tree-sitter-vento
- python314Packages.tree-sitter-grammars.tree-sitter-vento.dist
- steelix
- tree-sitter-grammars.tree-sitter-blueprint
- tree-sitter-grammars.tree-sitter-caddyfile
- tree-sitter-grammars.tree-sitter-cel
- tree-sitter-grammars.tree-sitter-dart
- tree-sitter-grammars.tree-sitter-fga
- tree-sitter-grammars.tree-sitter-git-rebase
- tree-sitter-grammars.tree-sitter-groovy
- tree-sitter-grammars.tree-sitter-ledger
- tree-sitter-grammars.tree-sitter-llvm
- tree-sitter-grammars.tree-sitter-mail
- tree-sitter-grammars.tree-sitter-mojo
- tree-sitter-grammars.tree-sitter-nu
- tree-sitter-grammars.tree-sitter-razor
- tree-sitter-grammars.tree-sitter-rego
- tree-sitter-grammars.tree-sitter-slint
- tree-sitter-grammars.tree-sitter-typespec
- tree-sitter-grammars.tree-sitter-vento

---
### `aarch64-linux`

  :white_check_mark: 89 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python313Packages.tree-sitter-grammars.tree-sitter-cel
- python313Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python313Packages.tree-sitter-grammars.tree-sitter-dart
- python313Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python313Packages.tree-sitter-grammars.tree-sitter-fga
- python313Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist
- python313Packages.tree-sitter-grammars.tree-sitter-groovy
- python313Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python313Packages.tree-sitter-grammars.tree-sitter-ledger
- python313Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python313Packages.tree-sitter-grammars.tree-sitter-llvm
- python313Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mail
- python313Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mojo
- python313Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python313Packages.tree-sitter-grammars.tree-sitter-nu
- python313Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python313Packages.tree-sitter-grammars.tree-sitter-razor
- python313Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python313Packages.tree-sitter-grammars.tree-sitter-rego
- python313Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python313Packages.tree-sitter-grammars.tree-sitter-slint
- python313Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-typespec
- python313Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python313Packages.tree-sitter-grammars.tree-sitter-vento
- python313Packages.tree-sitter-grammars.tree-sitter-vento.dist
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python314Packages.tree-sitter-grammars.tree-sitter-cel
- python314Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python314Packages.tree-sitter-grammars.tree-sitter-dart
- python314Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python314Packages.tree-sitter-grammars.tree-sitter-fga
- python314Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist
- python314Packages.tree-sitter-grammars.tree-sitter-groovy
- python314Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python314Packages.tree-sitter-grammars.tree-sitter-ledger
- python314Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python314Packages.tree-sitter-grammars.tree-sitter-llvm
- python314Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mail
- python314Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mojo
- python314Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python314Packages.tree-sitter-grammars.tree-sitter-nu
- python314Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python314Packages.tree-sitter-grammars.tree-sitter-razor
- python314Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python314Packages.tree-sitter-grammars.tree-sitter-rego
- python314Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python314Packages.tree-sitter-grammars.tree-sitter-slint
- python314Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-typespec
- python314Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python314Packages.tree-sitter-grammars.tree-sitter-vento
- python314Packages.tree-sitter-grammars.tree-sitter-vento.dist
- steelix
- tree-sitter-grammars.tree-sitter-blueprint
- tree-sitter-grammars.tree-sitter-caddyfile
- tree-sitter-grammars.tree-sitter-cel
- tree-sitter-grammars.tree-sitter-dart
- tree-sitter-grammars.tree-sitter-fga
- tree-sitter-grammars.tree-sitter-git-rebase
- tree-sitter-grammars.tree-sitter-groovy
- tree-sitter-grammars.tree-sitter-ledger
- tree-sitter-grammars.tree-sitter-llvm
- tree-sitter-grammars.tree-sitter-mail
- tree-sitter-grammars.tree-sitter-mojo
- tree-sitter-grammars.tree-sitter-nu
- tree-sitter-grammars.tree-sitter-razor
- tree-sitter-grammars.tree-sitter-rego
- tree-sitter-grammars.tree-sitter-slint
- tree-sitter-grammars.tree-sitter-typespec
- tree-sitter-grammars.tree-sitter-vento

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 89 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python313Packages.tree-sitter-grammars.tree-sitter-cel
- python313Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python313Packages.tree-sitter-grammars.tree-sitter-dart
- python313Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python313Packages.tree-sitter-grammars.tree-sitter-fga
- python313Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist
- python313Packages.tree-sitter-grammars.tree-sitter-groovy
- python313Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python313Packages.tree-sitter-grammars.tree-sitter-ledger
- python313Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python313Packages.tree-sitter-grammars.tree-sitter-llvm
- python313Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mail
- python313Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mojo
- python313Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python313Packages.tree-sitter-grammars.tree-sitter-nu
- python313Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python313Packages.tree-sitter-grammars.tree-sitter-razor
- python313Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python313Packages.tree-sitter-grammars.tree-sitter-rego
- python313Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python313Packages.tree-sitter-grammars.tree-sitter-slint
- python313Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-typespec
- python313Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python313Packages.tree-sitter-grammars.tree-sitter-vento
- python313Packages.tree-sitter-grammars.tree-sitter-vento.dist
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python314Packages.tree-sitter-grammars.tree-sitter-cel
- python314Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python314Packages.tree-sitter-grammars.tree-sitter-dart
- python314Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python314Packages.tree-sitter-grammars.tree-sitter-fga
- python314Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist
- python314Packages.tree-sitter-grammars.tree-sitter-groovy
- python314Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python314Packages.tree-sitter-grammars.tree-sitter-ledger
- python314Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python314Packages.tree-sitter-grammars.tree-sitter-llvm
- python314Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mail
- python314Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mojo
- python314Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python314Packages.tree-sitter-grammars.tree-sitter-nu
- python314Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python314Packages.tree-sitter-grammars.tree-sitter-razor
- python314Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python314Packages.tree-sitter-grammars.tree-sitter-rego
- python314Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python314Packages.tree-sitter-grammars.tree-sitter-slint
- python314Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-typespec
- python314Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python314Packages.tree-sitter-grammars.tree-sitter-vento
- python314Packages.tree-sitter-grammars.tree-sitter-vento.dist
- steelix
- tree-sitter-grammars.tree-sitter-blueprint
- tree-sitter-grammars.tree-sitter-caddyfile
- tree-sitter-grammars.tree-sitter-cel
- tree-sitter-grammars.tree-sitter-dart
- tree-sitter-grammars.tree-sitter-fga
- tree-sitter-grammars.tree-sitter-git-rebase
- tree-sitter-grammars.tree-sitter-groovy
- tree-sitter-grammars.tree-sitter-ledger
- tree-sitter-grammars.tree-sitter-llvm
- tree-sitter-grammars.tree-sitter-mail
- tree-sitter-grammars.tree-sitter-mojo
- tree-sitter-grammars.tree-sitter-nu
- tree-sitter-grammars.tree-sitter-razor
- tree-sitter-grammars.tree-sitter-rego
- tree-sitter-grammars.tree-sitter-slint
- tree-sitter-grammars.tree-sitter-typespec
- tree-sitter-grammars.tree-sitter-vento

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 89 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python313Packages.tree-sitter-grammars.tree-sitter-cel
- python313Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python313Packages.tree-sitter-grammars.tree-sitter-dart
- python313Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python313Packages.tree-sitter-grammars.tree-sitter-fga
- python313Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist
- python313Packages.tree-sitter-grammars.tree-sitter-groovy
- python313Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python313Packages.tree-sitter-grammars.tree-sitter-ledger
- python313Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python313Packages.tree-sitter-grammars.tree-sitter-llvm
- python313Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mail
- python313Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mojo
- python313Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python313Packages.tree-sitter-grammars.tree-sitter-nu
- python313Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python313Packages.tree-sitter-grammars.tree-sitter-razor
- python313Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python313Packages.tree-sitter-grammars.tree-sitter-rego
- python313Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python313Packages.tree-sitter-grammars.tree-sitter-slint
- python313Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-typespec
- python313Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python313Packages.tree-sitter-grammars.tree-sitter-vento
- python313Packages.tree-sitter-grammars.tree-sitter-vento.dist
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python314Packages.tree-sitter-grammars.tree-sitter-cel
- python314Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python314Packages.tree-sitter-grammars.tree-sitter-dart
- python314Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python314Packages.tree-sitter-grammars.tree-sitter-fga
- python314Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist
- python314Packages.tree-sitter-grammars.tree-sitter-groovy
- python314Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python314Packages.tree-sitter-grammars.tree-sitter-ledger
- python314Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python314Packages.tree-sitter-grammars.tree-sitter-llvm
- python314Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mail
- python314Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mojo
- python314Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python314Packages.tree-sitter-grammars.tree-sitter-nu
- python314Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python314Packages.tree-sitter-grammars.tree-sitter-razor
- python314Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python314Packages.tree-sitter-grammars.tree-sitter-rego
- python314Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python314Packages.tree-sitter-grammars.tree-sitter-slint
- python314Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-typespec
- python314Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python314Packages.tree-sitter-grammars.tree-sitter-vento
- python314Packages.tree-sitter-grammars.tree-sitter-vento.dist
- steelix
- tree-sitter-grammars.tree-sitter-blueprint
- tree-sitter-grammars.tree-sitter-caddyfile
- tree-sitter-grammars.tree-sitter-cel
- tree-sitter-grammars.tree-sitter-dart
- tree-sitter-grammars.tree-sitter-fga
- tree-sitter-grammars.tree-sitter-git-rebase
- tree-sitter-grammars.tree-sitter-groovy
- tree-sitter-grammars.tree-sitter-ledger
- tree-sitter-grammars.tree-sitter-llvm
- tree-sitter-grammars.tree-sitter-mail
- tree-sitter-grammars.tree-sitter-mojo
- tree-sitter-grammars.tree-sitter-nu
- tree-sitter-grammars.tree-sitter-razor
- tree-sitter-grammars.tree-sitter-rego
- tree-sitter-grammars.tree-sitter-slint
- tree-sitter-grammars.tree-sitter-typespec
- tree-sitter-grammars.tree-sitter-vento
