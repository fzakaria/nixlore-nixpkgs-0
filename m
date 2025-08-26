From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal: expose version 1.16
Date: Tue, 26 Aug 2025 08:04:30 +0000
Message-ID: <437046.patch.a3eea68e67c3@nixpkgs.nixlore.dev>
In-Reply-To: <437046@nixpkgs.nixlore.dev>
References: <437046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437046/commits/a3eea68e67c365f42220933058fb445a00db607f
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bad2ecb11ca1..e29fae59c31e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4731,6 +4731,7 @@ with pkgs;
     crystal_1_11
     crystal_1_14
     crystal_1_15
+    crystal_1_16
     crystal_1_17
     crystal
     ;
