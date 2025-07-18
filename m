From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 138.0.7204.100-1 -> 138.0.7204.157-1
Date: Fri, 18 Jul 2025 21:51:58 +0000
Message-ID: <426500.r3034891424@nixpkgs.nixlore.dev>
In-Reply-To: <426500@nixpkgs.nixlore.dev>
References: <426500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426500#pullrequestreview-3034891424
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/jzcbg3jixlxhhma425syih2ykinzv9sq-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426500`
Commit: `57a3cd9cd3c4895c6d6e51c346123ccbbb638c8a`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
