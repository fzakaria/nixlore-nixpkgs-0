From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musicfree-desktop: fix build by updating better-sqlite3
Date: Mon, 06 Apr 2026 01:48:13 +0000
Message-ID: <507138.patch.f5fa94dac5c0@nixpkgs.nixlore.dev>
In-Reply-To: <507138@nixpkgs.nixlore.dev>
References: <507138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507138/commits/f5fa94dac5c060ebccf4132565c53b976573ad15
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mu/musicfree-desktop/bump-deps.patch      | 17855 +++++++++++++++-
 pkgs/by-name/mu/musicfree-desktop/package.nix |     3 +-
 pkgs/by-name/mu/musicfree-desktop/update.sh   |     2 +-
 3 files changed, 17124 insertions(+), 736 deletions(-)

[nixlore: this patch is 809121 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/mu/musicfree-desktop/bump-deps.patch b/pkgs/by-name/mu/musicfree-desktop/bump-deps.patch
diff --git a/pkgs/by-name/mu/musicfree-desktop/package.nix b/pkgs/by-name/mu/musicfree-desktop/package.nix
diff --git a/pkgs/by-name/mu/musicfree-desktop/update.sh b/pkgs/by-name/mu/musicfree-desktop/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/f5fa94dac5c060ebccf4132565c53b976573ad15.patch
