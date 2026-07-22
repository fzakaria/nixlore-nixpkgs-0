From: "Kentaro Wuertele" <ken@wuertele.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add kentario
Date: Wed, 22 Jul 2026 16:52:02 +0000
Message-ID: <544612.patch.6c4887b19680@nixpkgs.nixlore.dev>
In-Reply-To: <544612@nixpkgs.nixlore.dev>
References: <544612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544612/commits/6c4887b19680dc35b1518740b7aecb8415c2c884
X-GitHub-Login: kentario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7e4c54b1362a..5e2c5d161a69 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14466,6 +14466,12 @@
     githubId = 28487599;
     keys = [ { fingerprint = "D9AF 0A42 09B7 C2DE 11A8  84BF ACBC 5536 60D9 993D"; } ];
   };
+  kentario = {
+    github = "kentario";
+    githubId = 48628650;
+    email = "ken+nixpkgs@wuertele.com";
+    name = "Kentaro";
+  };
   kentjames = {
     email = "jameschristopherkent@gmail.com";
     github = "KentJames";
