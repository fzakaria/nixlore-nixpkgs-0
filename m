From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] yarn-berry-fetcher: fix macOS sandbox builds
Date: Sun, 08 Nov 2026 19:45:09 +0000
Message-ID: <585073.c6726223276@nixpkgs.nixlore.dev>
In-Reply-To: <585073@nixpkgs.nixlore.dev>
References: <585073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585073#issuecomment-6726223276
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e9e0d4e`](https://github.com/Defelo/nixpkgs-review-gha/commit/e9e0d4ed67929fb223fc0f71f06b73495e6ea4d1))

Command: `nixpkgs-review pr 585073 -p prettier.offlineCache -p dokieli.offlineCache`
Commit: [`947b00e3d77fbe8716703fd59caf001b7c48fbfe`](https://github.com/NixOS/nixpkgs/commit/947b00e3d77fbe8716703fd59caf001b7c48fbfe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/947b00e3d77fbe8716703fd59caf001b7c48fbfe..pull/585073/head))
Merge: [`ae2809bb757225a72f78ec29970bb3db91afb413`](https://github.com/NixOS/nixpkgs/commit/ae2809bb757225a72f78ec29970bb3db91afb413)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/42516210791/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- dokieli.offlineCache
- prettier.offlineCache

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- dokieli.offlineCache
- prettier.offlineCache

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- dokieli.offlineCache
- prettier.offlineCache
