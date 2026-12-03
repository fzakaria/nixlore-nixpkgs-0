From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xray: add extraSettingsFiles option
Date: Thu, 03 Dec 2026 22:07:56 +0000
Message-ID: <562600.c7393784343@nixpkgs.nixlore.dev>
In-Reply-To: <562600@nixpkgs.nixlore.dev>
References: <562600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562600#issuecomment-7393784343
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 562600 --tests`
Commit: [`48b5714ead17516bf6aefcc2e53c3910a1442ef4`](https://github.com/NixOS/nixpkgs/commit/48b5714ead17516bf6aefcc2e53c3910a1442ef4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48b5714ead17516bf6aefcc2e53c3910a1442ef4..pull/562600/head))
Merge: [`2666088c6ba60786de4d42734f04a746b57a247d`](https://github.com/NixOS/nixpkgs/commit/2666088c6ba60786de4d42734f04a746b57a247d)

Triggered by @nix-julia (149073815)
Logs: https://github.com/nix-julia/nixpkgs-review-gha/actions/runs/47212839744/attempts/1

---
### `x86_64-linux`
:fast_forward: 3 packages marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedRcKernel
- nixos-install-tools.tests.nixos-tests.switchFromByAttrToFlake
- nixos-install-tools.tests.nixos-tests.switchToByAttr
:fast_forward: 44 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.bcache
- nixos-install-tools.tests.nixos-tests.bcachefsEncrypted
- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedLatestKernel
- nixos-install-tools.tests.nixos-tests.bcachefsMulti
- nixos-install-tools.tests.nixos-tests.bcachefsSimple
- nixos-install-tools.tests.nixos-tests.btrfsSimple
- nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape
- nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault
- nixos-install-tools.tests.nixos-tests.btrfsSubvols
- nixos-install-tools.tests.nixos-tests.clevisBcachefs
- nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback
- nixos-install-tools.tests.nixos-tests.clevisLuks
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpass
- nixos-install-tools.tests.nixos-tests.clevisLuksFallback
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpassFallback
- nixos-install-tools.tests.nixos-tests.clevisZfsFallback
- nixos-install-tools.tests.nixos-tests.clevisZfs
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback
- nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.grubCryptodiskLegacyBios
- nixos-install-tools.tests.nixos-tests.luksroot-format1
- nixos-install-tools.tests.nixos-tests.luksroot
- nixos-install-tools.tests.nixos-tests.lvm
- nixos-install-tools.tests.nixos-tests.luksroot-format2
- nixos-install-tools.tests.nixos-tests.separateBoot
- nixos-install-tools.tests.nixos-tests.separateBootFat
- nixos-install-tools.tests.nixos-tests.separateBootZfs
- nixos-install-tools.tests.nixos-tests.simple
- nixos-install-tools.tests.nixos-tests.simpleLabels
- nixos-install-tools.tests.nixos-tests.simpleProvided
- nixos-install-tools.tests.nixos-tests.simpleSpecialised
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.switchToFlake
- nixos-install-tools.tests.nixos-tests.stratisRoot
- nixos-install-tools.tests.nixos-tests.swraid
- tests.nixos-functions.nixos-test
- nixos-install-tools.tests.nixos-tests.zfsroot
