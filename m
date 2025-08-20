From: =?utf-8?q?Dr=C3=A5f=C3=B8lin?= <derg@drafolin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add drafolin
Date: Wed, 20 Aug 2025 11:14:07 +0000
Message-ID: <435232.patch.57475253fda6@nixpkgs.nixlore.dev>
In-Reply-To: <435232@nixpkgs.nixlore.dev>
References: <435232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435232/commits/57475253fda6cdbb124015d7f4c65268c7049487
X-GitHub-Login: drafolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2ce0ea992d7c..3366af96dbee 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6776,6 +6776,13 @@
     name = "Nico Jensch";
     keys = [ { fingerprint = "D245 D484 F357 8CB1 7FD6  DA6B 67DB 29BF F3C9 6757"; } ];
   };
+  drafolin = {
+    email = "derg@drafolin.ch";
+    github = "drafolin";
+    githubId = 66629792;
+    name = "Dråfølin";
+    keys = [ { fingerprint = "CAE2 9E73 0691 0AE9 1BD1  3D72 91A9 5557 C50B 4D3E"; } ];
+  };
   dragonginger = {
     email = "dragonginger10@gmail.com";
     github = "dragonginger10";
