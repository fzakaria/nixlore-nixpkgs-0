From: "Kenneth Tan" <i.am@kennethtan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add dustyhorizon
Date: Sat, 06 Sep 2025 14:10:51 +0000
Message-ID: <440677.patch.cdaafcba0396@nixpkgs.nixlore.dev>
In-Reply-To: <440677@nixpkgs.nixlore.dev>
References: <440677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440677/commits/cdaafcba039648345596f533ceb20c2fd58055e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a0317d844db18403bd8d3d0d19443e2d22273d3c)
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e50400a0739a..c135bc1f439e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6777,6 +6777,13 @@
     name = "Duncan Dean";
     keys = [ { fingerprint = "9484 44FC E03B 05BA 5AB0  591E C37B 1C1D 44C7 86EE"; } ];
   };
+  dustyhorizon = {
+    name = "Kenneth Tan";
+    email = "i.am@kennethtan.xyz";
+    github = "dustyhorizon";
+    githubId = 4987132;
+    keys = [ { fingerprint = "1021 2207 286B F15B 0CF1  C5EA D70C C9F5 CEF4 EEB8"; } ];
+  };
   DutchGerman = {
     name = "Stefan Visser";
     email = "stefan.visser@apm-ecampus.de";
