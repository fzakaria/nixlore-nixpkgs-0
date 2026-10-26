From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: update for 2026-10-26
Date: Mon, 26 Oct 2026 00:49:14 +0000
Message-ID: <579035.patch.ebd931f02dc9@nixpkgs.nixlore.dev>
In-Reply-To: <579035@nixpkgs.nixlore.dev>
References: <579035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579035/commits/ebd931f02dc9715b94437daed9c7dc039b3e8b47
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to [1] for removing leftover GNOME 48 extensions from
`extensions.json`.

[1] https://github.com/NixOS/nixpkgs/pull/575552
---
 .../desktops/gnome/extensions/extensions.json | 2457 +++--------------
 1 file changed, 448 insertions(+), 2009 deletions(-)

[nixlore: this patch is 4862311 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/ebd931f02dc9715b94437daed9c7dc039b3e8b47.patch
