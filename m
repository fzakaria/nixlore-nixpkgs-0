From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [26.05] discourse: 2026.7.1 -> 2026.8.0
Date: Sun, 27 Sep 2026 18:29:31 +0000
Message-ID: <567217.r5331522355@nixpkgs.nixlore.dev>
In-Reply-To: <567217@nixpkgs.nixlore.dev>
References: <567217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567217#pullrequestreview-5331522355
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567217 --tests`
Commit: `b3d484553b1a027b589ab03b8c683e89b2e3e3ca`

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.fullDiskEncryption

  ⏩ 6 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- tests.nixos-functions.nixos-test

  ✅ 2 tests built:

- discourse.tests.discourse (discourseAllPlugins.tests.discourse)
- discourse.tests.discourseAllPlugins (discourseAllPlugins.tests.discourseAllPlugins)

  ✅ 2 packages built:

- discourse
- discourseAllPlugins

</details

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
