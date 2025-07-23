From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_Ladybird_0-unstable-2025-06-27_=E2=86=92_0-?= =?utf-8?q?unstable-2025-07-22_(ANGLE_hell)?=
Date: Wed, 23 Jul 2025 12:40:15 +0000
Message-ID: <427679.c3107903535@nixpkgs.nixlore.dev>
In-Reply-To: <427679@nixpkgs.nixlore.dev>
References: <427679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427679#issuecomment-3107903535
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, yeah I'm in the process of wrestling with angle. 😭 

After adding "fuchsia" to `gclient2nix` I got past it disliking `checkout_fuchsia and not build_with_chromium`

https://github.com/google/angle/blob/7b20c2b1fbc7ac93a5bb17789604784783fe8cd5/DEPS#L761

Just waiting to see what it comes out with next.
