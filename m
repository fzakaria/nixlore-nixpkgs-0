From: "can" <medet@canakus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add medetcan
Date: Sat, 18 Jul 2026 14:10:53 +0000
Message-ID: <543246.patch.c7df5aa9d3ae@nixpkgs.nixlore.dev>
In-Reply-To: <543246@nixpkgs.nixlore.dev>
References: <543246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543246/commits/c7df5aa9d3aeb8030bd32e1d5abcc486b06520b9
X-GitHub-Login: medetcan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 4.8
Assisted-by: MiMo-v2.5
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9981fcfb9aea..112bec184fe5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17984,6 +17984,12 @@
     name = "meator";
     keys = [ { fingerprint = "7B0F 58A5 E0F1 A2EA 1157  8A73 1A14 CB34 64CB E5BF"; } ];
   };
+  medetcan = {
+    email = "medet@canakus.com";
+    github = "medetcan";
+    githubId = 10031984;
+    name = "Medet Can Akus";
+  };
   meditans = {
     email = "meditans@gmail.com";
     github = "meditans";
