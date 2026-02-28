From: "hoptodesk" <contact@hoptodesk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add hoptodesk
Date: Sat, 28 Feb 2026 09:38:05 +0000
Message-ID: <495142.patch.14dec16ff990@nixpkgs.nixlore.dev>
In-Reply-To: <495142@nixpkgs.nixlore.dev>
References: <495142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495142/commits/14dec16ff99029f784e7b298b6b27aec3b595a4b
X-GitHub-Login: hoptodesk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ca6e42c86957..f86aec244006 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10731,6 +10731,12 @@
     githubId = 25618740;
     name = "Vincent Cui";
   };
+  hoptodesk = {
+    name = "HopToDesk";
+    email = "app@hoptodesk.com";
+    github = "hoptodesk";
+    githubId = 103363758;
+  };
   hornwall = {
     email = "hannes@hornwall.me";
     github = "Hornwall";
