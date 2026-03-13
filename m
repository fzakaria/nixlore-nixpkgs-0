From: "MeckeDev" <crafted.mecke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cs2-chat-translator: format with treefmt
Date: Fri, 13 Mar 2026 20:17:41 +0000
Message-ID: <499663.patch.73f99763c9e7@nixpkgs.nixlore.dev>
In-Reply-To: <499663@nixpkgs.nixlore.dev>
References: <499663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499663/commits/73f99763c9e796a6cd6e47dac246521a220e45dd
X-GitHub-Login: MeckeDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/cs2-chat-translator/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/cs2-chat-translator/package.nix b/pkgs/by-name/cs/cs2-chat-translator/package.nix
index 13d9636333bc..e31442683387 100644
--- a/pkgs/by-name/cs/cs2-chat-translator/package.nix
+++ b/pkgs/by-name/cs/cs2-chat-translator/package.nix
@@ -1,4 +1,4 @@
-{ 
+{
   lib,
   buildNpmPackage,
   fetchFromGitHub,
