From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/nh: add faukah to maintainers
Date: Sat, 14 Mar 2026 00:22:25 +0000
Message-ID: <499714.patch.54fafb7e6682@nixpkgs.nixlore.dev>
In-Reply-To: <499714@nixpkgs.nixlore.dev>
References: <499714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499714/commits/54fafb7e6682db3d80a9b8ee1f15bc52c9115c8b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d3ac52a8761bc0efa5dcef50697678bb634abbf2)
---
 nixos/modules/programs/nh.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
index d40c445b2f6b..6ed9f1e919d2 100644
--- a/nixos/modules/programs/nh.nix
+++ b/nixos/modules/programs/nh.nix
@@ -12,6 +12,7 @@ in
     NotAShelf
     mdaniels5757
     viperML
+    faukah
   ];
 
   options.programs.nh = {
