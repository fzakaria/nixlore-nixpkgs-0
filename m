From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] edk2: add patches for CVE-2026-14968 and CVE-2026-18448
Date: Wed, 09 Dec 2026 21:57:32 +0000
Message-ID: <599829.c7567135131@nixpkgs.nixlore.dev>
In-Reply-To: <599829@nixpkgs.nixlore.dev>
References: <599829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599829#issuecomment-7567135131
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599829 --additional-package edk2.tests`
Commit: `60c1a73ee2304aeb4c8bbb415a818af1d15ccb1d`

---
### `aarch64-linux`

  ✅ 2 tests built:

- edk2.tests.systemdBootExtraEntries
- edk2.tests.uefiUsb

  ✅ 7 packages built:

- OVMF
- edk2
- edk2-uefi-shell
- OVMF-cloud-hypervisor
- goldboot
- OVMFFull
- quickemu
