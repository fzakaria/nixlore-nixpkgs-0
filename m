From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: fix btctl noninteractive regression
Date: Mon, 04 May 2026 16:29:48 +0000
Message-ID: <513361.c4372691395@nixpkgs.nixlore.dev>
In-Reply-To: <513361@nixpkgs.nixlore.dev>
References: <513361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513361#issuecomment-4372691395
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513361 -p bluez --checkout commit`
Commit: [`54b0b6031c7cafc3b5d6764d634dc1c1cf009255`](https://github.com/NixOS/nixpkgs/commit/54b0b6031c7cafc3b5d6764d634dc1c1cf009255) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54b0b6031c7cafc3b5d6764d634dc1c1cf009255..pull/513361/head))
Merge: [`fcca513ce3aaf3743ee483625adbca8a4e448cb8`](https://github.com/NixOS/nixpkgs/commit/fcca513ce3aaf3743ee483625adbca8a4e448cb8)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/25330198036

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- bluez
- bluez.dev (bluez.dev.dev, bluez.dev.test)
- bluez.test (bluez.test.dev, bluez.test.test)

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- bluez
- bluez.dev (bluez.dev.dev, bluez.dev.test)
- bluez.test (bluez.test.dev, bluez.test.test)

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 3 packages marked as broken and skipped:

- bluez
- bluez.dev
- bluez.test

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 3 packages marked as broken and skipped:

- bluez
- bluez.dev
- bluez.test
