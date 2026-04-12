From: =?utf-8?q?Alice_=E2=9C=A8=F0=9F=8C=99_Luna?= <alice@liquidnya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add liquidnya
Date: Sun, 12 Apr 2026 15:34:31 +0000
Message-ID: <509289.patch.51986d1f7964@nixpkgs.nixlore.dev>
In-Reply-To: <509289@nixpkgs.nixlore.dev>
References: <509289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509289/commits/51986d1f7964ad66ee8f4f8ea3ef369fc8b4d31d
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f5fc2ca49509..7e6e52710578 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17272,6 +17272,14 @@
     githubId = 591860;
     name = "Lionello Lunesu";
   };
+  liquidnya = {
+    name = "Alice ✨🌙 Luna";
+    github = "liquidnya";
+    githubId = 7364785;
+    email = "alice@liquidnya.dev";
+    matrix = "@liquidnya:matrix.org";
+    keys = [ { fingerprint = "7C2D E075 FA93 D61C C9A7  876F 7966 C19E 32F9 EF06"; } ];
+  };
   lisanna-dettwyler = {
     email = "lisanna.dettwyler@gmail.com";
     github = "lisanna-dettwyler";
