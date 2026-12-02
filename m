From: "Aaron Davis" <aaron.m.davis@comcast.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add amdlift
Date: Wed, 02 Dec 2026 05:53:05 +0000
Message-ID: <596440.patch.de00847a3691@nixpkgs.nixlore.dev>
In-Reply-To: <596440@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440/commits/de00847a3691a9a37c029e504cff3c0528d8fd88
X-GitHub-Login: amdlift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d0eab3bcf5d1..f4627ba0013d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1792,6 +1792,12 @@
     githubId = 2626481;
     name = "Ambroz Bizjak";
   };
+  amdlift = {
+    name = "Aaron Davis";
+    github = "amdlift";
+    githubId = 112142996;
+    email = "amdlift@proton.me";
+  };
   ameer = {
     name = "Ameer Taweel";
     email = "ameertaweel2002@gmail.com";
