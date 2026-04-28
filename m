From: =?utf-8?q?Alice_=E2=9C=A8=F0=9F=8C=99_Luna?= <alice@liquidnya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add liquidnya
Date: Tue, 28 Apr 2026 19:47:03 +0000
Message-ID: <514526.patch.42cb442c25b0@nixpkgs.nixlore.dev>
In-Reply-To: <514526@nixpkgs.nixlore.dev>
References: <514526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514526/commits/42cb442c25b0c85957cce59997124120d23319d2
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 32bd1ec9cbdd..deccefe41cb2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15616,6 +15616,14 @@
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
