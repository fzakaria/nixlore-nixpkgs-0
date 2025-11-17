From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnugrep, diffutils: fix cross on Darwin
Date: Mon, 17 Nov 2025 23:05:34 +0000
Message-ID: <462729.c3544219209@nixpkgs.nixlore.dev>
In-Reply-To: <462729@nixpkgs.nixlore.dev>
References: <462729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462729#issuecomment-3544219209
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462729 --package pkgsCross.gnu64.gnugrep --package pkgsCross.gnu64.diffutils`
Commit: `6bab44d2bbc60a57f9c403471c0f3a1f22375721`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- pkgsCross.gnu64.diffutils
- pkgsCross.gnu64.diffutils.info (pkgsCross.gnu64.diffutils.info.info)

  :white_check_mark: 2 packages built:

- pkgsCross.gnu64.gnugrep
- pkgsCross.gnu64.gnugrep.info (pkgsCross.gnu64.gnugrep.info.info)
