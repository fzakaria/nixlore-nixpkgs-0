From: "Samuel Grayson" <sam@samgrayson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add charmoniumQ
Date: Mon, 02 Nov 2026 18:17:38 +0000
Message-ID: <582341.patch.c6add402d21c@nixpkgs.nixlore.dev>
In-Reply-To: <582341@nixpkgs.nixlore.dev>
References: <582341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582341/commits/c6add402d21c23138702b0a09180749b1e88c2aa
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f1a3708a8be5..54c745cb2219 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5143,6 +5143,14 @@
     githubId = 47758554;
     name = "Charlotte Harludo";
   };
+  charmoniumQ = {
+    name = "Samuel Grayson";
+    github = "charmoniumQ";
+    githubId = 928570;
+    email = "sam+nixpkgs@samgrayson.me";
+    matrix = "@sam:samgrayson.me";
+    keys = [ { fingerprint = "FEF8 61C6 8EC9 08FF 3993  C9F7 41E8 F106 AF3C 2FC6"; } ];
+  };
   chayleaf = {
     email = "chayleaf-nix@pavluk.org";
     github = "chayleaf";
