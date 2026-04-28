From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/42] facter: update changelog
Date: Tue, 28 Apr 2026 22:01:06 +0000
Message-ID: <514568.patch.09f710e17e17@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/09f710e17e17b11e7c821735b33838ef9e7d2889
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/facter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/facter/package.nix b/pkgs/by-name/fa/facter/package.nix
index f6f17d982e27..92e34623e2d4 100644
--- a/pkgs/by-name/fa/facter/package.nix
+++ b/pkgs/by-name/fa/facter/package.nix
@@ -54,7 +54,7 @@ bundlerApp {
   };
 
   meta = {
-    changelog = "https://www.puppet.com/docs/puppet/latest/release_notes_facter.html";
+    changelog = "https://help.puppet.com/core//current/Content/PuppetCore/puppet_index.htm";
     description = "System inventory tool";
     homepage = "https://github.com/puppetlabs/facter";
     license = lib.licenses.asl20;
