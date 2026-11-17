From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] limine: add moraxyc to maintainers
Date: Tue, 17 Nov 2026 13:14:10 +0000
Message-ID: <589509.patch.9ebc9b1502d8@nixpkgs.nixlore.dev>
In-Reply-To: <589509@nixpkgs.nixlore.dev>
References: <589509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589509/commits/9ebc9b1502d8bc90a099901e6663861b7f222df8
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limine/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 3bbda6482495..80eed311d196 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -112,6 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       johnrtitor
       lzcunt
+      moraxyc
       prince213
       programmerlexi
       ryand56
