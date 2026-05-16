From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutecosmic: 0.1-unstable-2026-03-25 -> 0-unstable-2026-03-25
Date: Sat, 16 May 2026 06:47:18 +0000
Message-ID: <520731.patch.3588b1a55b7d@nixpkgs.nixlore.dev>
In-Reply-To: <520731@nixpkgs.nixlore.dev>
References: <520731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520731/commits/3588b1a55b7d0e35a82fe09a2f7c37fe9a079e22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutecosmic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cutecosmic/package.nix b/pkgs/by-name/cu/cutecosmic/package.nix
index cbdd6ae9c449..edef6943858d 100644
--- a/pkgs/by-name/cu/cutecosmic/package.nix
+++ b/pkgs/by-name/cu/cutecosmic/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cutecosmic";
-  version = "0.1-unstable-2026-03-25";
+  version = "0-unstable-2026-03-25";
 
   src = fetchFromGitHub {
     owner = "IgKh";
