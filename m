From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/42] aflplusplus: update changelog
Date: Tue, 28 Apr 2026 22:00:50 +0000
Message-ID: <514568.patch.abf365b733ce@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/abf365b733cef9007459ddf505bcebb2c8082acf
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/aflplusplus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
index 9e92be083985..4de08b963434 100644
--- a/pkgs/tools/security/aflplusplus/default.nix
+++ b/pkgs/tools/security/aflplusplus/default.nix
@@ -244,7 +244,7 @@ let
         and improvements from the community
       '';
       homepage = "https://aflplus.plus";
-      changelog = "https://aflplus.plus/docs/changelog";
+      changelog = "https://aflplus.plus/docs/changelog/";
       license = lib.licenses.asl20;
       platforms = [
         "x86_64-linux"
