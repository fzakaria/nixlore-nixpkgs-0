From: "poacher" <poacher@poacher.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add poacher
Date: Fri, 14 Aug 2026 20:50:18 +0000
Message-ID: <552778.patch.7a345c2d3f66@nixpkgs.nixlore.dev>
In-Reply-To: <552778@nixpkgs.nixlore.dev>
References: <552778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552778/commits/7a345c2d3f6691bbed8de338c0a4d4aada12b72d
X-GitHub-Login: poach3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a51f0db04b84..ba7f17a52b39 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22741,6 +22741,12 @@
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
