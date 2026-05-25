From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add proteus
Date: Mon, 25 May 2026 05:50:26 +0000
Message-ID: <523893.patch.fb0910d1a8d6@nixpkgs.nixlore.dev>
In-Reply-To: <523893@nixpkgs.nixlore.dev>
References: <523893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523893/commits/fb0910d1a8d6e4f95dc57be620a72761d9494c55
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Proteus Qian <sudaku233@outlook.com>
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3242041cde63..6215bc02ec55 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22220,6 +22220,13 @@
     githubId = 20529712;
     name = "William Harrell";
   };
+  proteus = {
+    name = "Proteus Qian";
+    github = "magic0whi";
+    githubId = 28147340;
+    email = "sudaku233@outlook.com";
+    keys = [ { fingerprint = "9C63 5181 306E 1D7F EA53  8587 75DB 2526 83B0 7650"; } ];
+  };
   protoben = {
     email = "protob3n@gmail.com";
     github = "protoben";
