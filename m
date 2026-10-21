From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dms-shell: rename to dux-shell, 1.6.3 -> 2.0.0
Date: Wed, 21 Oct 2026 07:37:04 +0000
Message-ID: <576705.c6310681908@nixpkgs.nixlore.dev>
In-Reply-To: <576705@nixpkgs.nixlore.dev>
References: <576705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576705#issuecomment-6310681908
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 576705`
Commit: [`33a27767df310157ebeefb86d15bb4e41deaa2f0`](https://github.com/NixOS/nixpkgs/commit/33a27767df310157ebeefb86d15bb4e41deaa2f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33a27767df310157ebeefb86d15bb4e41deaa2f0..pull/576705/head))
Merge: [`cb830d316981b861706a5fe7e70b0ec0ce488e81`](https://github.com/NixOS/nixpkgs/commit/cb830d316981b861706a5fe7e70b0ec0ce488e81)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/39559858881/attempts/1

---
### `x86_64-linux`
:fast_forward: 4 packages present in ofBorgs evaluation, but not found in the checkout:

- dankcalendar
- dgop
- dms-greeter
- dms-shell
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- dux-calendar
- dux-dgop
- dux-greeter
- dux-shell

---
### `aarch64-linux`
:fast_forward: 4 packages present in ofBorgs evaluation, but not found in the checkout:

- dankcalendar
- dgop
- dms-greeter
- dms-shell
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- dux-calendar
- dux-dgop
- dux-greeter
- dux-shell

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- dgop
:x: 1 package failed to build:

- dux-dgop
