From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/42] cwtch-ui: update changelog
Date: Tue, 28 Apr 2026 22:01:04 +0000
Message-ID: <514568.patch.c5c1edd457c4@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/c5c1edd457c4b9ee00c88d3c26feb3b521e010a8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwtch-ui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
index cfd59016c7be..7d3abcf01edb 100644
--- a/pkgs/by-name/cw/cwtch-ui/package.nix
+++ b/pkgs/by-name/cw/cwtch-ui/package.nix
@@ -80,7 +80,7 @@ flutter329.buildFlutterApplication {
   meta = {
     description = "Messaging app built on the cwtch decentralized, privacy-preserving, multi-party messaging protocol";
     homepage = "https://cwtch.im/";
-    changelog = "https://docs.cwtch.im/changelog";
+    changelog = "https://docs.cwtch.im/changelog/";
     license = lib.licenses.mit;
     mainProgram = "cwtch";
     platforms = [ "x86_64-linux" ];
