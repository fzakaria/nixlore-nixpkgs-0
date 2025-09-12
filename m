From: "Quote" <123989069+Silk-OT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add Silk-OT
Date: Fri, 12 Sep 2025 23:17:44 +0000
Message-ID: <442500.patch.c2f248bd2309@nixpkgs.nixlore.dev>
In-Reply-To: <442500@nixpkgs.nixlore.dev>
References: <442500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442500/commits/c2f248bd23099ac635038e439818995e83fd2a70
X-GitHub-Login: quotejericho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 347b35e84e6d..db89197feb77 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23792,6 +23792,12 @@
     name = "Nikolay Korotkiy";
     keys = [ { fingerprint = "ADF4 C13D 0E36 1240 BD01  9B51 D1DE 6D7F 6936 63A5"; } ];
   };
+  Silk-OT = {
+    name = "Quote";
+    email = "quotesilk@proton.me";
+    github = "Silk-OT";
+    githubId = 123989069;
+  };
   silky = {
     name = "Noon van der Silk";
     email = "noonsilk+nixpkgs@gmail.com";
