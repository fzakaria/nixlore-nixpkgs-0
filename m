From: "Sleroq" <hireme@sleroq.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add sleroq
Date: Mon, 19 Jan 2026 17:25:23 +0000
Message-ID: <481702.patch.5c46a28ae266@nixpkgs.nixlore.dev>
In-Reply-To: <481702@nixpkgs.nixlore.dev>
References: <481702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481702/commits/5c46a28ae266832e361c43cb7e5cb9cbe961ec29
X-GitHub-Login: sleroq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 413061ab2dfa..9015a5e789e4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24578,6 +24578,14 @@
     githubId = 1505617;
     name = "Sean Lee";
   };
+  sleroq = {
+    name = "Sleroq";
+    email = "sleroq@cum.army";
+    github = "sleroq";
+    matrix = "@sleroq:sleroq.link";
+    githubId = 52239427;
+    keys = [ { fingerprint = "2502 640F 4254 7933 FEF1  7A33 3414 5C1D B76E 618F"; } ];
+  };
   SlothOfAnarchy = {
     email = "slothofanarchy1@gmail.com";
     matrix = "@michel.weitbrecht:helsinki-systems.de";
