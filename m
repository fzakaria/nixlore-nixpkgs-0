From: "Eric Ripa" <eric@ripa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add eripa
Date: Fri, 18 Jul 2025 00:43:11 +0000
Message-ID: <426247.patch.411cdc160cc8@nixpkgs.nixlore.dev>
In-Reply-To: <426247@nixpkgs.nixlore.dev>
References: <426247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426247/commits/411cdc160cc83839a69aaa387ea09a09fd5ffd2c
X-GitHub-Login: eripa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 04a1e3c0b6d3..4f7b1393fb1f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7719,6 +7719,13 @@
     github = "ErinvanderVeen";
     githubId = 10973664;
   };
+  eripa = {
+    name = "Eric Ripa";
+    email = "eric@ripa.io";
+    keys = [ { fingerprint = "L2IODNAzlzi0tkpCy4LHixqMUhkEas9D3+mo4a+PQZg"; } ];
+    github = "eripa";
+    githubId = 1429673;
+  };
   ern775 = {
     email = "eren.demir2479090@gmail.com";
     github = "ern775";
