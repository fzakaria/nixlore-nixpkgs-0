From: "andreashgk" <andreas@hgk.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add andreashgk
Date: Thu, 06 Nov 2025 12:47:54 +0000
Message-ID: <459138.patch.e140f4cbd60c@nixpkgs.nixlore.dev>
In-Reply-To: <459138@nixpkgs.nixlore.dev>
References: <459138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459138/commits/e140f4cbd60cc2b8bef8937619ab3e80051e7668
X-GitHub-Login: andreashgk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9fb4f3493ab8..87335921b1b0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1625,6 +1625,13 @@
     githubId = 24651767;
     name = "Felix Andreas";
   };
+  andreashgk = {
+    name = "andreashgk";
+    email = "andreas@hgk.me";
+    github = "andreashgk";
+    githubId = 36563463;
+    keys = [ { fingerprint = "E1C1 693D 0FF7 E8FD 73F2  C145 A894 A279 2F01 5C46"; } ];
+  };
   andreasvoss = {
     name = "andreasvoss";
     email = "andreas@anvo.dk";
