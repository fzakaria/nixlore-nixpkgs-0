From: "pompydev" <hello@pompy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add pompydev
Date: Thu, 14 May 2026 07:33:52 +0000
Message-ID: <520033.patch.b4d7f0309868@nixpkgs.nixlore.dev>
In-Reply-To: <520033@nixpkgs.nixlore.dev>
References: <520033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520033/commits/b4d7f0309868a98f90069375523741d132185be2
X-GitHub-Login: pompydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c75c0dfde4f2..81b8608a7edd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21949,6 +21949,13 @@
     githubId = 138074;
     name = "Pedro Pombeiro";
   };
+  pompydev = {
+    name = "pomp";
+    github = "pompydev";
+    githubId = 201753364;
+    email = "hello@pompy.dev";
+    keys = [ { fingerprint = "C11A 893F DB6F 2EFF 2312  57B0 9E9C 8C5C 4A36 1D83"; } ];
+  };
   pongo1231 = {
     email = "pongo12310@gmail.com";
     github = "pongo1231";
