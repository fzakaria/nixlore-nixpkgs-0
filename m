From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] nixos-vars: remove editorconfig file
Date: Wed, 29 Jul 2026 18:52:16 +0000
Message-ID: <547171.patch.6bcc599d35f5@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/6bcc599d35f570a4aa13d71f25dd3f96ac7f765c
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-vars/.editorconfig | 5 -----
 1 file changed, 5 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-vars/.editorconfig

diff --git a/pkgs/by-name/ni/nixos-vars/.editorconfig b/pkgs/by-name/ni/nixos-vars/.editorconfig
deleted file mode 100644
index 2a116ffb6623..000000000000
--- a/pkgs/by-name/ni/nixos-vars/.editorconfig
+++ /dev/null
@@ -1,5 +0,0 @@
-root = true
-
-[*.py]
-indent_style = tab
-indent_size = 2
