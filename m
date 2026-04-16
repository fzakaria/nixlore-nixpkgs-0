From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wordpressPackages.plugins.friends: init
Date: Thu, 16 Apr 2026 06:24:22 +0000
Message-ID: <510492.patch.7521fb4f030b@nixpkgs.nixlore.dev>
In-Reply-To: <510492@nixpkgs.nixlore.dev>
References: <510492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510492/commits/7521fb4f030b69e390e8b9aae6deceeecc96518e
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
index df85c69dec0e..4c39dd55c4a7 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
@@ -10,6 +10,7 @@
 , "co-authors-plus": "gpl2Plus"
 , "disable-xml-rpc": "gpl2Plus"
 , "embed-extended": "gpl2Plus"
+, "friends": "gpl2Only"
 , "gutenberg": "gpl2Plus"
 , "hcaptcha-for-forms-and-more": "gpl2Only"
 , "hello-dolly": "gpl2Plus"
