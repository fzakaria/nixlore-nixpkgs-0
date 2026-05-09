From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.27.1 -> 1.27.2
Date: Sat, 09 May 2026 18:28:14 +0000
Message-ID: <518447.r4258301835@nixpkgs.nixlore.dev>
In-Reply-To: <518447@nixpkgs.nixlore.dev>
References: <518447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518447#pullrequestreview-4258301835
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/sunfish-shogi/shogihome/compare/v1.27.1...v1.27.2
```console
> /nix/store/2z8bsmc5vfklw743g1hv1lvv8gqwm0z9-shogihome-1.27.2/bin/shogihome
[2026-05-10T03:24:34.961] [INFO] app - start main process: linux /nix/store/z923iix382lvj2iq6247fwqlf2g3xf4l-electron-unwrapped-40.9.2/libexec/electron/electron 106978
[2026-05-10T03:24:34.962] [INFO] app - app: electron-shogi 1.27.2
```
https://github.com/user-attachments/assets/9e900c4f-cd77-421c-ae85-953924499026

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518447`
Commit: `d51600ad2f7d7738f6282985fe8671cf988e02c1`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- shogihome
- tests.config-nix-unit

### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- shogihome
- tests.config-nix-unit

Reviewed-by: kachick <kachick@users.noreply.github.com>
