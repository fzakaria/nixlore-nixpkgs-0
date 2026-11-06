From: "Joel Hooimeyer" <me@sgme.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add sgme
Date: Fri, 06 Nov 2026 23:02:47 +0000
Message-ID: <584193.patch.27b1dde71148@nixpkgs.nixlore.dev>
In-Reply-To: <584193@nixpkgs.nixlore.dev>
References: <584193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584193/commits/27b1dde71148fe9c8e6043a2c01936e8c0b67e04
X-GitHub-Login: sgmedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e3af96a1cffa..4a041f311dd3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26839,6 +26839,14 @@
     name = "sg-qwt";
     githubId = 115715554;
   };
+  sgme = {
+    name = "Joel Hooimeyer";
+    github = "sgmedev";
+    githubId = 30369708;
+    email = "me@sgme.dev";
+    matrix = "@me:sgme.dev";
+    keys = [ { fingerprint = "1564 7B74 F2A8 5ABF 612A  9FE3 DCFB C76B 68FD 635F"; } ];
+  };
   sgo = {
     email = "stig@stig.io";
     github = "stigtsp";
