From: "Kyle Manna" <kyle@kylemanna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: Add kylemanna
Date: Thu, 05 Nov 2026 08:40:13 +0000
Message-ID: <583516.patch.b0b3d9c594a2@nixpkgs.nixlore.dev>
In-Reply-To: <583516@nixpkgs.nixlore.dev>
References: <583516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583516/commits/b0b3d9c594a2b9d1650f686f6d3e299befe2f103
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Register Kyle Manna as maintainer of the Ouster SDK packages.

Assisted-by: Codex (GPT-6)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4bf41c694010..7ce76b816a58 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16155,6 +16155,12 @@
     githubId = 20408518;
     email = "kylelovestoad+nixpkgs@protonmail.com";
   };
+  kylemanna = {
+    name = "Kyle Manna";
+    email = "kyle@kylemanna.com";
+    github = "kylemanna";
+    githubId = 936367;
+  };
   kyleondy = {
     email = "kyle@ondy.org";
     github = "KyleOndy";
