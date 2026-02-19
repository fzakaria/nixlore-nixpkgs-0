From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 26.1.2.11-stable -> 26.1.3.52-stable
Date: Thu, 19 Feb 2026 22:30:41 +0000
Message-ID: <492278.patch.b5c4bec210c2@nixpkgs.nixlore.dev>
In-Reply-To: <492278@nixpkgs.nixlore.dev>
References: <492278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492278/commits/b5c4bec210c2c6bf003b7c62b1f0aec753fcda13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index bfa3c9f64f31..f02241164921 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.1.2.11-stable";
-  rev = "53779390caa67a65a2368cdbb7533ed925608ba9";
-  hash = "sha256-azzrQ37AhC0KvA7ZMLlSSWxEdwzSfrbaBFSUerOqVCY=";
+  version = "26.1.3.52-stable";
+  rev = "5549f2acae95c6d627654f50e212a85d059a55f9";
+  hash = "sha256-7Ww7vQNjvR65Ycw2jnetyy6s8KkHOylzFey+K2xBLjM=";
   lts = false;
 }
