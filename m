From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] emacsPackages.manualPackages.eaf-browser: 0-unstable-2025-06-14 -> 0-unstable-2025-06-13
Date: Sat, 06 Dec 2025 11:27:50 +0000
Message-ID: <468382.patch.45f34c984d2a@nixpkgs.nixlore.dev>
In-Reply-To: <468382@nixpkgs.nixlore.dev>
References: <468382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468382/commits/45f34c984d2a4d943b8db99be68ce253ae37a866
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/eaf-browser/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix
index 005323cf11f0..2d4ec9560ff3 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix
@@ -16,7 +16,7 @@
 melpaBuild (finalAttrs: {
 
   pname = "eaf-browser";
-  version = "0-unstable-2025-06-14";
+  version = "0-unstable-2025-06-13";
 
   src = fetchFromGitHub {
     owner = "emacs-eaf";
