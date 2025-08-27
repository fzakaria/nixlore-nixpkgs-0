From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 139.0.7258.138-1 -> 139.0.7258.154-1
Date: Wed, 27 Aug 2025 17:10:02 +0000
Message-ID: <437572.r3160895856@nixpkgs.nixlore.dev>
In-Reply-To: <437572@nixpkgs.nixlore.dev>
References: <437572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437572#pullrequestreview-3160895856
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/60vc1z0xw6ldxqwrfm2lk2rdlyjchgaz-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437572`
Commit: `eb765b4d4e7f102de19f8f7d36d632c8bcb69583`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
