From: "Varun Narravula" <varun@snare.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fosrl-newt: add water-sucks to maintainers
Date: Sun, 14 Dec 2025 06:09:56 +0000
Message-ID: <470630.patch.adf7b99402e7@nixpkgs.nixlore.dev>
In-Reply-To: <470630@nixpkgs.nixlore.dev>
References: <470630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470630/commits/adf7b99402e73cffe56105c64fc667165cf11f2a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c0a6aaf0640a9a743184f788444ae088dee13011)
---
 pkgs/by-name/fo/fosrl-newt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/fosrl-newt/package.nix b/pkgs/by-name/fo/fosrl-newt/package.nix
index e9c58ca6cbac..5cce3cb1d2c8 100644
--- a/pkgs/by-name/fo/fosrl-newt/package.nix
+++ b/pkgs/by-name/fo/fosrl-newt/package.nix
@@ -42,6 +42,7 @@ buildGoModule rec {
       fab
       jackr
       sigmasquadron
+      water-sucks
     ];
     mainProgram = "newt";
   };
