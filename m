From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave: drop matteopacini as maintainer
Date: Thu, 12 Feb 2026 22:04:26 +0000
Message-ID: <489940.patch.547f0b7b5fb7@nixpkgs.nixlore.dev>
In-Reply-To: <489940@nixpkgs.nixlore.dev>
References: <489940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489940/commits/547f0b7b5fb7979d37201b5592cc5e0dbb133cc5
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brave/make-brave.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 7104061ddd32..3a8bc5f082ad 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -303,7 +303,6 @@ stdenv.mkDerivation {
       jefflabonte
       nasirhm
       buckley310
-      matteopacini
     ];
     platforms = [
       "aarch64-linux"
