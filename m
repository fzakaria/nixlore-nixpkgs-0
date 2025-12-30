From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsidplayfp: 2.15.2 -> 2.16.0
Date: Tue, 30 Dec 2025 09:36:58 +0000
Message-ID: <470955.r3617719719@nixpkgs.nixlore.dev>
In-Reply-To: <470955@nixpkgs.nixlore.dev>
References: <470955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470955#pullrequestreview-3617719719
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470955`
Commit: `5ae0ee01fcd41c53678fc15d8720e40c02659b9d`

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- animeko
- audacious
- audacious-plugins
- libsidplayfp
- libsidplayfp.doc
- nixpkgs-manual
- qmmp
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- sidplayfp

---
```
[nix-shell:~/.cache/nixpkgs-review/pr-470955-1]$ sidplayfp ~/Downloads/I_Dug_Some_Graves_Youll_Never_Find.sid 
+------------------------------------------------------+
|  SIDPLAYFP - Music Player and C64 SID Chip Emulator  |
|       Sidplayfp V2.15.2, Libsidplayfp V2.16.0        |
+------------------------------------------------------+
| Title        : I Dug Graves You'll Never Find        |
| Author       : Sascha Zeidler (Linus)                |
| Released     : 2017 MultiStyle Labs                  |
+------------------------------------------------------+
| Playlist     : 1/1 (tune 1/1[1])                     |
| Song Length  : NO SLDB                               |
+------------------------------------------------------+
| Kernal ROM   : None - Some tunes may not play!       |
| BASIC ROM    : None - Basic tunes will not play!     |
| Chargen ROM  : None                                  |
+------------------------------------------------------+
Playing, press ESC to stop...00:19
```

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
