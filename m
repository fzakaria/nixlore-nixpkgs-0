From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firecrawl-mcp: 3.24.0 -> 3.36.1
Date: Sat, 22 Aug 2026 07:52:46 +0000
Message-ID: <555323.patch.4ccb0b3c818f@nixpkgs.nixlore.dev>
In-Reply-To: <555323@nixpkgs.nixlore.dev>
References: <555323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555323/commits/4ccb0b3c818f26ffa983429f13c9a72856f63d30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firecrawl-mcp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/firecrawl-mcp/package.nix b/pkgs/by-name/fi/firecrawl-mcp/package.nix
index 0e59b2968e19..c615fd8b6c14 100644
--- a/pkgs/by-name/fi/firecrawl-mcp/package.nix
+++ b/pkgs/by-name/fi/firecrawl-mcp/package.nix
@@ -15,7 +15,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "firecrawl-mcp";
-  version = "3.24.0";
+  version = "3.36.1";
   __structuredAttrs = true;
   strictDeps = true;
 
