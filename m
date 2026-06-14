From: "Michaili K" <git@michaili.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers: add michailik
Date: Sun, 14 Jun 2026 11:45:58 +0000
Message-ID: <531631.patch.66764d235eab@nixpkgs.nixlore.dev>
In-Reply-To: <531631@nixpkgs.nixlore.dev>
References: <531631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531631/commits/66764d235eabcc98e46c8b25e9975d4e85a97fa7
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0493c46b735c24b27770a88fb706713afcefa79c)
---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ff839753e820..1fd0f7a38859 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18898,6 +18898,14 @@
     github = "michaelvanstraten";
     githubId = 50352631;
   };
+  michailik = {
+    name = "Michail Konstantinidis";
+    github = "MichailiK";
+    githubId = 39029839;
+    email = "git@michaili.dev";
+    matrix = "@michailik:matrix.org";
+    keys = [ { fingerprint = "BF68 0E5D 6D55 01B3 17EF  B7D6 8704 07F9 D274 E6BA"; } ];
+  };
   michalrus = {
     email = "m@michalrus.com";
     github = "michalrus";
