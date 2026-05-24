From: "Alvaro Viejo" <alvaro.viejo@yoquec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add yoquec
Date: Sun, 24 May 2026 16:46:42 +0000
Message-ID: <523679.patch.aa45ab19e0ac@nixpkgs.nixlore.dev>
In-Reply-To: <523679@nixpkgs.nixlore.dev>
References: <523679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523679/commits/aa45ab19e0acc616fbed3f93d63afac5d129d499
X-GitHub-Login: Yoquec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fbc686a01017..cc5eeb3bb6ec 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -31099,6 +31099,13 @@
       { fingerprint = "D2A8 A906 ACA7 B6D6 575E 9A2F 3A49 5054 6EA6 9E5C"; }
     ];
   };
+  yoquec = {
+    email = "alvaro.viejo@yoquec.com";
+    github = "yoquec";
+    githubId = 59575696;
+    name = "Alvaro Viejo";
+    matrix = "@yoquec.com:matrix.org";
+  };
   yorickvp = {
     email = "yorickvanpelt@gmail.com";
     matrix = "@yorickvp:matrix.org";
