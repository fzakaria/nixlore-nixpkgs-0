From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] idris2: drop RossSmyth from maintainers
Date: Sun, 31 May 2026 03:18:12 +0000
Message-ID: <526206.patch.4da5fcf42bcb@nixpkgs.nixlore.dev>
In-Reply-To: <526206@nixpkgs.nixlore.dev>
References: <526206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526206/commits/4da5fcf42bcbff5507c610ed2418f9e04de60f81
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/idris2/unwrapped.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/id/idris2/unwrapped.nix b/pkgs/by-name/id/idris2/unwrapped.nix
index d932f720ba31..dc6bb9bb3a48 100644
--- a/pkgs/by-name/id/idris2/unwrapped.nix
+++ b/pkgs/by-name/id/idris2/unwrapped.nix
@@ -166,7 +166,6 @@ stdenv.mkDerivation (finalAttrs: {
       fabianhjr
       wchresta
       mattpolzin
-      RossSmyth
     ];
     platforms = lib.platforms.all;
   };
