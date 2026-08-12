From: =?utf-8?q?Eren_Ar=C4=B1?= <erenari27@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add erenari
Date: Wed, 12 Aug 2026 09:51:23 +0000
Message-ID: <551808.patch.b2e388e1304a@nixpkgs.nixlore.dev>
In-Reply-To: <551808@nixpkgs.nixlore.dev>
References: <551808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551808/commits/b2e388e1304acddf1e68288a589fa8c373331b9f
X-GitHub-Login: ErenAri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-4-8)
---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 067dadb64638..842c8fd5f503 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8481,6 +8481,11 @@
     name = "Alexandre Iooss";
     keys = [ { fingerprint = "2D37 1AD2 7E2B BC77 97E1  B759 6C79 278F 3FCD CC02"; } ];
   };
+  erenari = {
+    github = "ErenAri";
+    githubId = 67584761;
+    name = "Eren Arı";
+  };
   ereslibre = {
     email = "ereslibre@ereslibre.es";
     matrix = "@ereslibre:matrix.org";
