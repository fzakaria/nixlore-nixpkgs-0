From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use new combined memtest86plus binary
Date: Thu, 27 Nov 2025 07:16:01 +0000
Message-ID: <465509.c3584485931@nixpkgs.nixlore.dev>
In-Reply-To: <465509@nixpkgs.nixlore.dev>
References: <465509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465509#issuecomment-3584485931
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465509 --package memtest86plus.tests --package nixosTests.boot.uefiCdrom --package memtest86plus`
Commit: `1658867f0a7fdefe24963b08bf642c5f5a7715ef`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.boot.uefiCdrom

  :white_check_mark: 2 packages built:

- memtest86plus
- memtest86plus.tests.systemd-boot-memtest
