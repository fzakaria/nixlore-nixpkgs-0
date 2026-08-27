From: "May Otto" <may@theghostsip.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add marrobHD
Date: Thu, 27 Aug 2026 08:23:40 +0000
Message-ID: <556957.patch.5247b1951755@nixpkgs.nixlore.dev>
In-Reply-To: <556957@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957/commits/5247b195175558d8f332fb2dea6e511e26133469
X-GitHub-Login: marrobHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ba3ae502d07c..b44b9b1db237 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17743,6 +17743,17 @@
     githubId = 56825922;
     name = "Markus Nyman";
   };
+  marrobHD = {
+    email = "may@kuzu.sh";
+    github = "marrobHD";
+    githubId = 29308361;
+    name = "May";
+    keys = [
+      {
+        fingerprint = "2908 6DCF 6374 6968 DACA  8B8F 8B5F F186 D06F 16B9";
+      }
+    ];
+  };
   marsupialgutz = {
     email = "mars@possums.xyz";
     github = "skulldogged";
