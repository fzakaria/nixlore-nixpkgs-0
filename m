From: "August Deer" <august@augustdeer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add AugustDeer
Date: Tue, 20 Oct 2026 23:47:17 +0000
Message-ID: <576597.patch.14507412c42c@nixpkgs.nixlore.dev>
In-Reply-To: <576597@nixpkgs.nixlore.dev>
References: <576597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576597/commits/14507412c42cbca8af160ac9f64d364ebfbf6423
X-GitHub-Login: AugustDeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 33d4d77ed4d8..c8975b172c34 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2907,6 +2907,13 @@
     github = "auchter";
     githubId = 1190483;
   };
+  AugustDeer = {
+    email = "august@augustdeer.com";
+    github = "AugustDeer";
+    githubId = 153777330;
+    keys = [ { fingerprint = "20E3 D713 5379 ACEF C9BF  E537 4D9B FFF0 C24F 5930"; } ];
+    name = "August Deer";
+  };
   augustebaum = {
     email = "auguste.apple@gmail.com";
     github = "augustebaum";
