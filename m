From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskbook: regenerate lockfile
Date: Sat, 16 May 2026 00:16:05 +0000
Message-ID: <520664.patch.49e59516c620@nixpkgs.nixlore.dev>
In-Reply-To: <520664@nixpkgs.nixlore.dev>
References: <520664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520664/commits/49e59516c620d32eafb649d2d9eb7b91aa17c89c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes dependabot alerts.
---
 pkgs/by-name/ta/taskbook/package-lock.json | 6351 ++++++++++----------
 pkgs/by-name/ta/taskbook/package.nix       |    2 +-
 2 files changed, 3322 insertions(+), 3031 deletions(-)

[nixlore: this patch is 333282 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ta/taskbook/package-lock.json b/pkgs/by-name/ta/taskbook/package-lock.json
diff --git a/pkgs/by-name/ta/taskbook/package.nix b/pkgs/by-name/ta/taskbook/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/49e59516c620d32eafb649d2d9eb7b91aa17c89c.patch
