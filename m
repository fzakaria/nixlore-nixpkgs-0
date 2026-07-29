From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] nixos-vars: remove gitignore
Date: Wed, 29 Jul 2026 18:52:17 +0000
Message-ID: <547171.patch.4ba74a2c9eb2@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/4ba74a2c9eb2f51433569faf33f35031138f5520
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-vars/.gitignore | 4 ----
 1 file changed, 4 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-vars/.gitignore

diff --git a/pkgs/by-name/ni/nixos-vars/.gitignore b/pkgs/by-name/ni/nixos-vars/.gitignore
deleted file mode 100644
index 76260238a4df..000000000000
--- a/pkgs/by-name/ni/nixos-vars/.gitignore
+++ /dev/null
@@ -1,4 +0,0 @@
-.direnv
-result
-__pycache__
-.nixos-test-history
