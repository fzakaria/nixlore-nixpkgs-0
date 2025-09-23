From: "Ivy Pierlot" <ivyp@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] haskellPackages.kmonad: add auscyber as maintainer
Date: Tue, 23 Sep 2025 04:35:33 +0000
Message-ID: <445407.patch.2db6f4e8a8cf@nixpkgs.nixlore.dev>
In-Reply-To: <445407@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407/commits/2db6f4e8a8cfe3e751c2744b749e723f9aa3aa9c
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index a44decc86752..977e75c6aa59 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -196,6 +196,8 @@ package-maintainers:
     - hevm
   athas:
     - futhark
+  auscyber:
+    - kmonad
   bdesham:
     - pinboard-notes-backup
   berberman:
