From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-ink: 0.1.1-unstable-2025-02-05 -> 0-unstable-2025-02-05
Date: Tue, 12 May 2026 04:50:08 +0000
Message-ID: <519253.patch.079180b4a41b@nixpkgs.nixlore.dev>
In-Reply-To: <519253@nixpkgs.nixlore.dev>
References: <519253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519253/commits/079180b4a41b10a45c2f6c581a4c507a11f3187d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 42f674918f5c..786890704189 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1218,9 +1218,9 @@
   };
 
   ink = {
-    version = "0.1.1-unstable-2025-02-05";
+    version = "0-unstable-2025-02-05";
     url = "github:rhizoome/tree-sitter-ink";
-    rev = "3bafa20b888b97a505164fa9ee3812c331b2b809";
+    rev = "13771c1722a18311f94c0a4fee884ee7a06911bd";
     hash = "sha256-i+e+eaiAzTx2n9A0mlQ1SStGTbcS4LQJfmK8uNpzNiI=";
     meta = {
       license = lib.licenses.asl20;
