From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.split-tabs: 0-unstable-2026-05-13 -> 0-unstable-2026-05-13
Date: Fri, 15 May 2026 16:39:52 +0000
Message-ID: <520551.patch.f08fe99bd93d@nixpkgs.nixlore.dev>
In-Reply-To: <520551@nixpkgs.nixlore.dev>
References: <520551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520551/commits/f08fe99bd93d564c328e86a4db4d8c1523e40540
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/terrakok/split-tabs.yazi/compare/ca95efc94a3a62e6e58c741f60801c1a0ddba1a6...6da6089a0943bf5b9ee18942a890c294d4f227bc
---
 pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix b/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix
index a15e5869cf6e..b6dec940a6bf 100644
--- a/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix
@@ -11,8 +11,8 @@ mkYaziPlugin {
   src = fetchFromGitHub {
     owner = "terrakok";
     repo = "split-tabs.yazi";
-    rev = "ca95efc94a3a62e6e58c741f60801c1a0ddba1a6";
-    hash = "sha256-ic09opWZcoJ874bU2HN+5Y9mbnZEnvds+abqRQYuiYE=";
+    rev = "6da6089a0943bf5b9ee18942a890c294d4f227bc";
+    hash = "sha256-vIJNXmkIp5mjWuS/madKI/m9N8D4d6HaIyzeantrkig=";
   };
 
   meta = {
