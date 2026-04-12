From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2026.01 -> 2026.04
Date: Sun, 12 Apr 2026 15:42:06 +0000
Message-ID: <509062.r4095214715@nixpkgs.nixlore.dev>
In-Reply-To: <509062@nixpkgs.nixlore.dev>
References: <509062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509062#pullrequestreview-4095214715
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Booting on PineTab2 works as well (tested without the patchset from https://lists.denx.de/pipermail/u-boot/2025-January/577641.html as AFAICT that's not ported to 04 yet and it didn't apply cleanly, so didn't test uboot video out or USB keyboard in this time)

Reviewed-by: raboof <raboof@users.noreply.github.com>
