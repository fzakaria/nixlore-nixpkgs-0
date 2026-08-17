From: "Charlie Graven" <charlie@graven.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add chgrv
Date: Mon, 17 Aug 2026 09:24:06 +0000
Message-ID: <553581.patch.7746acc0e8d3@nixpkgs.nixlore.dev>
In-Reply-To: <553581@nixpkgs.nixlore.dev>
References: <553581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553581/commits/7746acc0e8d3f6edc3d170cb0003a876dc5c64f5
X-GitHub-Login: chgrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 85fe14190fed..fe60a3e623a9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5039,6 +5039,12 @@
     githubId = 18648043;
     name = "Daniel Cartwright";
   };
+  chgrv = {
+    name = "Charlie Graven";
+    email = "charlie@graven.se";
+    github = "chgrv";
+    githubId = 614975;
+  };
   Chili-Man = {
     email = "dr.elhombrechile@gmail.com";
     name = "Diego Rodriguez";
