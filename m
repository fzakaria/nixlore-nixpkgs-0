From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libguestfs: 1.56.2 -> 1.58.1; guestfs-tools: 1.52.3 -> 1.54.0
Date: Mon, 27 Apr 2026 12:06:13 +0000
Message-ID: <506530.c4326810447@nixpkgs.nixlore.dev>
In-Reply-To: <506530@nixpkgs.nixlore.dev>
References: <506530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506530#issuecomment-4326810447
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506530 --extra-nixpkgs-config '{ allowBroken = false; }'`
Commit: `2dac70302fbf0ed907a267df14bbae853b5c019d`

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man

  :white_check_mark: 6 packages built:

- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- nixpkgs-manual
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- vagrant
