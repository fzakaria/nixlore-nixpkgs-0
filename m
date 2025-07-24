From: "m-saghir" <m.m.b.saghir@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] git-ignore: zed project configuration.
Date: Thu, 24 Jul 2025 03:23:44 +0000
Message-ID: <427948.patch.28bbb2a1a736@nixpkgs.nixlore.dev>
In-Reply-To: <427948@nixpkgs.nixlore.dev>
References: <427948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427948/commits/28bbb2a1a736703dd8f4aab316fb66c24e5d4ce1
X-GitHub-Login: m-saghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.gitignore b/.gitignore
index 4327aeb119e5..156adb050ae2 100644
--- a/.gitignore
+++ b/.gitignore
@@ -8,6 +8,7 @@
 .nixos-test-history
 .vscode/
 .helix/
+.zed/
 outputs/
 result-*
 result
