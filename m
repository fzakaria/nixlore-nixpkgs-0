From: "crop" <crop_tech@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add crop
Date: Mon, 15 Jun 2026 22:25:04 +0000
Message-ID: <532108.patch.61bfac53212a@nixpkgs.nixlore.dev>
In-Reply-To: <532108@nixpkgs.nixlore.dev>
References: <532108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532108/commits/61bfac53212ae12c920cb00901c351dff549514a
X-GitHub-Login: crop2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index aac1da3c21f4..2381e027592b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5723,6 +5723,12 @@
     githubId = 4162215;
     keys = [ { fingerprint = "CE97 9DEE 904C 26AA 3716  78C2 96A4 38F9 EE72 572F"; } ];
   };
+  crop = {
+    email = "crop_tech@proton.me";
+    name = "crop";
+    github = "crop2000";
+    githubId = 176233921;
+  };
   crschnick = {
     email = "crschnick@xpipe.io";
     name = "Christopher Schnick";
