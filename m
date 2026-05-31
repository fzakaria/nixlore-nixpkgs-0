From: "Ben Haskins" <ben.haskins@spang.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add benhaskins
Date: Sun, 31 May 2026 17:56:01 +0000
Message-ID: <526443.patch.f1c02cad9633@nixpkgs.nixlore.dev>
In-Reply-To: <526443@nixpkgs.nixlore.dev>
References: <526443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526443/commits/f1c02cad9633c6b29178ddb06a0ece2c286eed5c
X-GitHub-Login: benhaskins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c1f695d0e898..fd97510b65c6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3347,6 +3347,13 @@
     githubId = 4313548;
     name = "Ben Sparks";
   };
+  benhaskins = {
+    name = "Ben Haskins";
+    email = "ben.haskins@spang.co.uk";
+    github = "benhaskins";
+    githubId = 179679961;
+    keys = [ { fingerprint = "bnYZE0VGodlVwh/eUlqGQsAHeSE0hBPbo2EN2LrGu0M"; } ];
+  };
   benhiemer = {
     name = "Benedikt Hiemer";
     email = "ben.email@posteo.de";
