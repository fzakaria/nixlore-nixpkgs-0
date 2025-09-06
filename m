From: "Alexander Johansen" <alex@alejoh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] maintainers: add alejoheu
Date: Sat, 06 Sep 2025 23:57:01 +0000
Message-ID: <440787.patch.0926bfc5f45a@nixpkgs.nixlore.dev>
In-Reply-To: <440787@nixpkgs.nixlore.dev>
References: <440787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440787/commits/0926bfc5f45addd3f84b0d4af6e7cdfeb1283bf4
X-GitHub-Login: alejoheu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 281368ab7a5d..51050c74b34b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1092,6 +1092,17 @@
     githubId = 1078000;
     name = "Alejandro Sánchez Medina";
   };
+  alejoheu = {
+    email = "alex@alejoh.eu";
+    github = "alejoheu";
+    githubId = 144659394;
+    name = "Alexander Johansen";
+    keys = [
+      {
+        fingerprint = "602C 67BD 90DE 3A4A 2318 75AD BF7F 4F95 FE2D 3F0B";
+      }
+    ];
+  };
   aleksana = {
     email = "me@aleksana.moe";
     github = "Aleksanaa";
