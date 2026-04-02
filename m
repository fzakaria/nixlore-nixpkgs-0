From: "qr243vbi" <qr243vbi@atomicmail.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update nekobox.nix
Date: Thu, 02 Apr 2026 02:53:59 +0000
Message-ID: <505890.patch.1c42285b0999@nixpkgs.nixlore.dev>
In-Reply-To: <505890@nixpkgs.nixlore.dev>
References: <505890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505890/commits/1c42285b0999baf32ec4023fd861b902b571952c
X-GitHub-Login: qr243vbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nekobox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/nekobox.nix b/nixos/modules/programs/nekobox.nix
index 4518ad964416..936f43b73a6a 100644
--- a/nixos/modules/programs/nekobox.nix
+++ b/nixos/modules/programs/nekobox.nix
@@ -73,5 +73,5 @@ in
         '';
   };
 
-  meta.maintainers = with lib.maintainers; [ qr243vbi ];
+  meta.maintainers = with lib.maintainers; [  ];
 }
