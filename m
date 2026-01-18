From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: drop noreferences
Date: Sun, 18 Jan 2026 22:16:54 +0000
Message-ID: <481444.patch.18958ec50499@nixpkgs.nixlore.dev>
In-Reply-To: <481444@nixpkgs.nixlore.dev>
References: <481444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481444/commits/18958ec50499df63a6b73057ababc683e36973bd
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last maintained package (nimbo) has been removed.

Thank you for your contributions!
Please feel free to add yourself back when adopting a new package.
---
 maintainers/maintainer-list.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2484f0dc7bce..68a338197ad0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19099,12 +19099,6 @@
     github = "0xnook";
     githubId = 88323754;
   };
-  noreferences = {
-    email = "norkus@norkus.net";
-    github = "jozuas";
-    githubId = 13085275;
-    name = "Juozas Norkus";
-  };
   norfair = {
     email = "syd@cs-syd.eu";
     github = "NorfairKing";
