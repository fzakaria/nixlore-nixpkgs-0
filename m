From: "Alvaro Viejo" <alvaro.viejo@yoquec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add yoquec
Date: Wed, 22 Jul 2026 12:32:55 +0000
Message-ID: <544533.patch.7525b56cc57a@nixpkgs.nixlore.dev>
In-Reply-To: <544533@nixpkgs.nixlore.dev>
References: <544533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544533/commits/7525b56cc57a7c28adcdaebea49269b4c3746ae0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa45ab19e0acc616fbed3f93d63afac5d129d499)
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d438be2e70e5..555483af5c28 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30467,6 +30467,13 @@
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
