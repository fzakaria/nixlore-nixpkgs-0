From: "ximimoments" <valentinomartinezferreira456@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] remove unnecessary default.nix
Date: Sat, 07 Mar 2026 23:57:20 +0000
Message-ID: <497735.patch.5c9a4db88b2a@nixpkgs.nixlore.dev>
In-Reply-To: <497735@nixpkgs.nixlore.dev>
References: <497735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497735/commits/5c9a4db88b2aefae6e1d18eadbceac48a5c294f1
X-GitHub-Login: ximimoments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katifetch/default.nix | 1 -
 1 file changed, 1 deletion(-)
 delete mode 100644 pkgs/by-name/ka/katifetch/default.nix

diff --git a/pkgs/by-name/ka/katifetch/default.nix b/pkgs/by-name/ka/katifetch/default.nix
deleted file mode 100644
index 32d035465bd5..000000000000
--- a/pkgs/by-name/ka/katifetch/default.nix
+++ /dev/null
@@ -1 +0,0 @@
-(import ./package.nix)
