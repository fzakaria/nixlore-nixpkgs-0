From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] qpwgraph: Add matthiasbeyer as maintainer
Date: Sat, 15 Nov 2025 19:04:41 +0000
Message-ID: <462013.patch.abaf03a9b344@nixpkgs.nixlore.dev>
In-Reply-To: <462013@nixpkgs.nixlore.dev>
References: <462013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462013/commits/abaf03a9b3443dc224f033a9d907da32bb4cb5e2
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/qp/qpwgraph/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qp/qpwgraph/package.nix b/pkgs/by-name/qp/qpwgraph/package.nix
index 9bb5f30d00ff..5f4c5e9014de 100644
--- a/pkgs/by-name/qp/qpwgraph/package.nix
+++ b/pkgs/by-name/qp/qpwgraph/package.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
       kanashimia
       exi
       Scrumplex
+      matthiasbeyer
     ];
     mainProgram = "qpwgraph";
   };
