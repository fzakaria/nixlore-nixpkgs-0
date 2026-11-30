From: "cfinn" <cfinn68916@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add cfinn
Date: Mon, 30 Nov 2026 23:03:36 +0000
Message-ID: <595836.patch.57c6641151ae@nixpkgs.nixlore.dev>
In-Reply-To: <595836@nixpkgs.nixlore.dev>
References: <595836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595836/commits/57c6641151ae4f167b481ed9d9961d375f25f60e
X-GitHub-Login: cfinn68916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cfinn <cfinn68916@proton.me>
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 110ae4a64860..9d7e464d5640 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5110,6 +5110,13 @@
     githubId = 118519066;
     name = "Ceridwen Weaving";
   };
+  cfinn = {
+    email = "cfinn68916@proton.me";
+    github = "cfinn68916";
+    githubId = 56322557;
+    name = "Claire Finn";
+    keys = [ { fingerprint = "5D9D 5FE3 FE6F 4369 EC34 A2CD E2FD 6535 70DC 48E1"; } ];
+  };
   cfouche = {
     email = "chaddai.fouche@gmail.com";
     github = "Chaddai";
