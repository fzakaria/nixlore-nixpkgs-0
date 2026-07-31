From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivaldi-ffmpeg-codecs: drop sarahec as maintainer
Date: Fri, 31 Jul 2026 06:38:18 +0000
Message-ID: <547653.patch.6690880374cd@nixpkgs.nixlore.dev>
In-Reply-To: <547653@nixpkgs.nixlore.dev>
References: <547653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547653/commits/6690880374cda4b4d6afd17fe39db6f259744072
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wash my hands of this.
---
 pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
index b232d3bd6ad1..73d7350c7414 100644
--- a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
+++ b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
@@ -53,7 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
       betaboon
       cawilliamson
       fptje
-      sarahec
       brw
     ];
     platforms = [
