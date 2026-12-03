From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add rntpts
Date: Thu, 03 Dec 2026 21:18:44 +0000
Message-ID: <597213.patch.8d3966d00b75@nixpkgs.nixlore.dev>
In-Reply-To: <597213@nixpkgs.nixlore.dev>
References: <597213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597213/commits/8d3966d00b75b5d65ea45ac3c3ceae63e171237d
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cb599954b6be..ada23fb42943 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25787,6 +25787,14 @@
     name = "Michele Guerini Rocco";
     keys = [ { fingerprint = "92B2 904F D293 C94D C4C9  3E6B BFBA F4C9 75F7 6450"; } ];
   };
+  rntpts = {
+    name = "rntpts";
+    github = "rntpts";
+    githubId = 325411005;
+    email = "nix+nixpkgs@rntpts.de";
+    matrix = "@rntpts:synapse.rntpts.de";
+    keys = [ { fingerprint = "EB0A C0B0 F23A 6C7F 7CA5  7945 686D 85F6 0DF5 D14F"; } ];
+  };
   roastiek = {
     email = "r.dee.b.b@gmail.com";
     github = "roastiek";
