From: "poacher" <poacher@poacher.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add poacher
Date: Mon, 07 Dec 2026 20:05:18 +0000
Message-ID: <598902.patch.8900db1ae24f@nixpkgs.nixlore.dev>
In-Reply-To: <598902@nixpkgs.nixlore.dev>
References: <598902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598902/commits/8900db1ae24f353d2045fdff263704c3777d024b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a345c2d3f6691bbed8de338c0a4d4aada12b72d)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8a2263d60c20..a6235f7837ac 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22080,6 +22080,12 @@
     name = "Kevin Mullins";
     keys = [ { fingerprint = "2CD2 B030 BD22 32EF DF5A  008A 3618 20A4 5DB4 1E9A"; } ];
   };
+  poacher = {
+    email = "poacher@poacher.dev";
+    github = "poach3r";
+    githubId = 58641438;
+    name = "Henry Matonis";
+  };
   podium868909 = {
     email = "89096245@proton.me";
     github = "podium868909";
