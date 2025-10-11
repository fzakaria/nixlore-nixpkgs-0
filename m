From: "chuck" <chuckorde@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add chuckorde
Date: Sat, 11 Oct 2025 22:39:14 +0000
Message-ID: <451163.patch.aea8fc01a7d9@nixpkgs.nixlore.dev>
In-Reply-To: <451163@nixpkgs.nixlore.dev>
References: <451163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451163/commits/aea8fc01a7d9a4232d71a93e27aff84aea19662c
X-GitHub-Login: chuckorde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 500b13917dc6..2f5fcddd72dc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4708,6 +4708,12 @@
     githubId = 31200881;
     keys = [ { fingerprint = "5D03 A5E6 0754 A3E3 CA57 5037 E838 CED8 1CFF D3F9"; } ];
   };
+  chuckorde = {
+    name = "Chuck Orde";
+    email = "chuckorde@gmail.com";
+    github = "chuckorde";
+    githubId = 2244935;
+  };
   chvp = {
     email = "nixpkgs@cvpetegem.be";
     matrix = "@charlotte:vanpetegem.me";
