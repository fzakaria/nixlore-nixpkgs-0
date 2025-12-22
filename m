From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] libopenmpt: 0.8.3 -> 0.8.4
Date: Mon, 22 Dec 2025 12:36:19 +0000
Message-ID: <473193.r3603927770@nixpkgs.nixlore.dev>
In-Reply-To: <473193@nixpkgs.nixlore.dev>
References: <473193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473193#pullrequestreview-3603927770
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473193 --package libopenmpt.bin`
Commit: `01e9ec9df0bb0d29a8f7918b981e60561b382055`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libopenmpt.bin (libopenmpt.bin.bin, libopenmpt.bin.dev)

---

Playback sounds fine. Patchlevel bump, so should be fine to backport. LGTM.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
