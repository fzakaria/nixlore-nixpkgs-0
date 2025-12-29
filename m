From: "Matanya" <matanya@loewenthal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add matanyall
Date: Mon, 29 Dec 2025 16:57:28 +0000
Message-ID: <475092.patch.7504ecbac5b6@nixpkgs.nixlore.dev>
In-Reply-To: <475092@nixpkgs.nixlore.dev>
References: <475092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475092/commits/7504ecbac5b6d44d3e658d290f1bbae99af11762
X-GitHub-Login: matanyall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amp-Thread-ID: https://ampcode.com/threads/T-019b6af9-4824-7638-8c1b-81c26fec93b8
Co-authored-by: Amp <amp@ampcode.com>
---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e97bbf07a1de..8420b1ff3ebf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16291,6 +16291,17 @@
     githubId = 36074738;
     name = "MasterEvarior";
   };
+  matanyall = {
+    email = "matanya@loewenthal.net";
+    github = "matanyall";
+    githubId = 28307422;
+    name = "Matanya Loewenthal";
+    keys = [
+      {
+        fingerprint = "50E3 E2DF 756A 1C25 9AAF  C1B8 1B48 7B28 582B 9C51";
+      }
+    ];
+  };
   matdibu = {
     email = "contact@mateidibu.dev";
     github = "matdibu";
