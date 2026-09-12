From: "Jan Arends" <jan.arends@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add jaads to list of maintainers
Date: Sat, 12 Sep 2026 13:39:28 +0000
Message-ID: <562595.patch.1ca39a200500@nixpkgs.nixlore.dev>
In-Reply-To: <562595@nixpkgs.nixlore.dev>
References: <562595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562595/commits/1ca39a200500912f802f902efd225689445ad57e
X-GitHub-Login: jaads
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4ff10f07d5cd..9a51150e27b1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12620,6 +12620,12 @@
     githubId = 49811314;
     keys = [ { fingerprint = "CC36 4CF4 32DD 443F 27FC  033C 3475 AA20 D72F 6A93"; } ];
   };
+  jaads = {
+    name = "Jan Arends";
+    email = "kontakt@jaads.de";
+    github = "jaads";
+    githubId = 34009329;
+  };
   jaanonim = {
     name = "Jaanonim";
     email = "mat8mro@gmail.com";
