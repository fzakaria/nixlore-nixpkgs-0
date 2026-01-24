From: "tarzst" <git.3myp3@slmail.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add name-tar-xz
Date: Sat, 24 Jan 2026 13:17:57 +0000
Message-ID: <483360.patch.1bb78ff11774@nixpkgs.nixlore.dev>
In-Reply-To: <483360@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360/commits/1bb78ff11774715ed36ee3e83464d42331fad2f9
X-GitHub-Login: name-tar-xz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ba6d2b7ed416..bfc27e98e0f2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19125,6 +19125,11 @@
     githubId = 72071763;
     name = "Yusup Urazaev";
   };
+  name-tar-xz = {
+    github = "name-tar-xz";
+    githubId = 54463026;
+    name = "name-tar-xz";
+  };
   namore = {
     email = "namor@hemio.de";
     github = "namore";
