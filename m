From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] tipidee: 0.0.6.0 -> 0.0.7.1
Date: Tue, 27 Jan 2026 15:25:45 +0000
Message-ID: <484409.patch.f52aea02dfa7@nixpkgs.nixlore.dev>
In-Reply-To: <484409@nixpkgs.nixlore.dev>
References: <484409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484409/commits/f52aea02dfa7ce31c37dd3468ea58e6e98937889
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/tipidee/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/skaware-packages/tipidee/default.nix b/pkgs/development/skaware-packages/tipidee/default.nix
index 2505aaf4b94d..9b822903866b 100644
--- a/pkgs/development/skaware-packages/tipidee/default.nix
+++ b/pkgs/development/skaware-packages/tipidee/default.nix
@@ -6,8 +6,8 @@
 
 skawarePackages.buildPackage {
   pname = "tipidee";
-  version = "0.0.6.0";
-  sha256 = "sha256-4q3YvhCJAi43kCQbk6xKWj5Y2tZF9dkZ+MunRM1KFwI=";
+  version = "0.0.7.1";
+  sha256 = "sha256-ah5JwvCvWqRNuO3sK5KUxPXPaLg6eDGatJkE+KUv63M=";
 
   description = "HTTP 1.1 webserver, serving static files and CGI/NPH";
 
