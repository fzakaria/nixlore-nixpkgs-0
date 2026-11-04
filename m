From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-desktop: 2.0.0-unstable-2026-08-31 -> 2.1.0-pre1-unstable-2026-11-07
Date: Wed, 04 Nov 2026 21:50:55 +0000
Message-ID: <580900.c6643018666@nixpkgs.nixlore.dev>
In-Reply-To: <580900@nixpkgs.nixlore.dev>
References: <580900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580900#issuecomment-6643018666
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at runtime on NixOS x86_64 (hybrid Intel UHD 630 + GTX 1060, Mesa 26.1.8).

jellyfin-desktop on master segfaults on startup on this laptop. With this bump it starts normally and plays with direct play.

LGTM.
