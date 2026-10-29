From: "bernelius" <bob@bernelius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add bernelius
Date: Thu, 29 Oct 2026 12:32:07 +0000
Message-ID: <580492.patch.5317bfc48be3@nixpkgs.nixlore.dev>
In-Reply-To: <580492@nixpkgs.nixlore.dev>
References: <580492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580492/commits/5317bfc48be343a36749cb8e03baa5bc762b7f44
X-GitHub-Login: bernelius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1cf84e92dcf8..bdafdc6ce015 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3713,6 +3713,12 @@
     githubId = 410028;
     name = "Tobias Bergkvist";
   };
+  bernelius = {
+    name = "Bob Hegdal";
+    matrix = "@bernelius:matrix.org";
+    github = "bernelius";
+    githubId = 54585616;
+  };
   berquist = {
     name = "Eric Berquist";
     email = "eric.berquist@gmail.com";
