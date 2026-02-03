From: "Franek" <contact@sador.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add sadorowo
Date: Tue, 03 Feb 2026 16:26:38 +0000
Message-ID: <486599.patch.2a3084f29d7b@nixpkgs.nixlore.dev>
In-Reply-To: <486599@nixpkgs.nixlore.dev>
References: <486599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486599/commits/2a3084f29d7ba5b18c743a5160b6bbdf2e1bf755
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c1f632d50fc3..9a4c8bed918a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23333,6 +23333,14 @@
     github = "saadndm";
     githubId = 88615188;
   };
+  sadorowo = {
+    name = "Franciszek Pilch";
+    email = "contact@sador.me";
+    matrix = "@boss:sador.me";
+    github = "sadorowo";
+    githubId = 97941280;
+    keys = [ { fingerprint = "1983 18AD C53B 4668 80EF  2AF0 5503 FB2E 3229 D890"; } ];
+  };
   sagikazarmark = {
     name = "Mark Sagi-Kazar";
     email = "mark.sagikazar@gmail.com";
