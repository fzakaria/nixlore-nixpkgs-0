From: "Plume" <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update lib/attrsets.nix
Date: Sun, 24 Aug 2025 10:35:36 +0000
Message-ID: <436434.patch.2368ddda00d5@nixpkgs.nixlore.dev>
In-Reply-To: <436434@nixpkgs.nixlore.dev>
References: <436434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436434/commits/2368ddda00d5041291e8de546a2791168322b17c
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Johannes Kirschbauer <hsjobeki+github@gmail.com>
---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index ccc68f1f8996..f97e700f7113 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1226,7 +1226,7 @@ rec {
 
     `xs`
 
-    : A list of strings used as generator.
+    : A list of strings `s` used as generator.
 
     `f`
 
