From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: fix darwin build
Date: Sat, 31 Oct 2026 06:11:07 +0000
Message-ID: <581275.c6539934126@nixpkgs.nixlore.dev>
In-Reply-To: <581275@nixpkgs.nixlore.dev>
References: <581275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581275#issuecomment-6539934126
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`404bb93`](https://github.com/Defelo/nixpkgs-review-gha/commit/404bb931a41762b9410c629b5a0a334164839f84))

Command: `nixpkgs-review pr 581275`
Commit: [`d54c49e8bde2395726974e1c660ae94f15cd6158`](https://github.com/NixOS/nixpkgs/commit/d54c49e8bde2395726974e1c660ae94f15cd6158) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d54c49e8bde2395726974e1c660ae94f15cd6158..pull/581275/head))
Merge: [`3fbc578cc22e592110bd37bce011f36dcf29020c`](https://github.com/NixOS/nixpkgs/commit/3fbc578cc22e592110bd37bce011f36dcf29020c)

Logs: https://github.com/cybardev/nixpkgs-review-action/actions/runs/41173850488/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- ccache
- ccacheWrapper
- ccacheStdenv
- ollama-vulkan

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- ccache
- ccacheWrapper
- ccacheStdenv
- ollama-vulkan

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- ccache
- ccacheStdenv
- ccacheWrapper
