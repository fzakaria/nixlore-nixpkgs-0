From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] maintainers: add proteus
Date: Thu, 21 May 2026 17:57:37 +0000
Message-ID: <522744.patch.d03c8fbabc82@nixpkgs.nixlore.dev>
In-Reply-To: <522744@nixpkgs.nixlore.dev>
References: <522744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522744/commits/d03c8fbabc828c701bbd9e79d738b5d9296d6edf
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Proteus Qian <sudaku233@outlook.com>
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7d9405e63b6e..0219f98408f5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23945,6 +23945,13 @@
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
