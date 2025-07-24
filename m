From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 138.0.7204.157-1 -> 138.0.7204.168-1
Date: Thu, 24 Jul 2025 10:41:10 +0000
Message-ID: <427921.r3051113484@nixpkgs.nixlore.dev>
In-Reply-To: <427921@nixpkgs.nixlore.dev>
References: <427921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427921#pullrequestreview-3051113484
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/yd1gskik2frsqhm05a5n6xlirlkm1jr5-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427921`
Commit: `03eb460d0356ea92b1f78f471dba41ae1e660213`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
