From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: statically link libffi
Date: Mon, 09 Nov 2026 21:31:14 +0000
Message-ID: <582764.c6751986225@nixpkgs.nixlore.dev>
In-Reply-To: <582764@nixpkgs.nixlore.dev>
References: <582764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582764#issuecomment-6751986225
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ea7da58`](https://github.com/Defelo/nixpkgs-review-gha/commit/ea7da589b8ff87ff2492ce3a5bc1f7f1391e47ae))

Command: `nixpkgs-review pr 582764`
Commit: [`efc1f12c1749ec517a6c20d04117807266cdc63e`](https://github.com/NixOS/nixpkgs/commit/efc1f12c1749ec517a6c20d04117807266cdc63e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efc1f12c1749ec517a6c20d04117807266cdc63e..pull/582764/head))
Merge: [`2d7b78be757867de6088dfede2a5f5ddb6b9d1cf`](https://github.com/NixOS/nixpkgs/commit/2d7b78be757867de6088dfede2a5f5ddb6b9d1cf)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/42699350118/attempts/1

---
### `x86_64-linux`

  :fast_forward: 4 packages blacklisted:

- tests.writers.bin.babashka
- tests.writers.simple.babashka
- tests.writers.wrapping.babashka
- tests.writers.wrapping.babashka-bin

  :white_check_mark: 6 packages built:

- babashka-unwrapped
- bbin
- babashka
- keylight-cli
- neil
- clojure-mcp-light

---
### `aarch64-linux`

  :fast_forward: 4 packages blacklisted:

- tests.writers.bin.babashka
- tests.writers.simple.babashka
- tests.writers.wrapping.babashka
- tests.writers.wrapping.babashka-bin

  :white_check_mark: 6 packages built:

- babashka
- babashka-unwrapped
- bbin
- keylight-cli
- neil
- clojure-mcp-light
