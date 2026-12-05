From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.redhat.ansible: 26.11.0 -> 26.11.1
Date: Sat, 05 Dec 2026 07:27:10 +0000
Message-ID: <597830.patch.a6abd5812c90@nixpkgs.nixlore.dev>
In-Reply-To: <597830@nixpkgs.nixlore.dev>
References: <597830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597830/commits/a6abd5812c90976fd30d4aeb95a88aaa2bbf7a6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 513656670ffe..0ed9df3b34fb 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3990,8 +3990,8 @@ let
         mktplcRef = {
           name = "ansible";
           publisher = "redhat";
-          version = "26.11.0";
-          hash = "sha256-zd8j5Cz1fEQSVuR7L9XfBs6NNKzJVgGSqj2SLGnves4=";
+          version = "26.11.1";
+          hash = "sha256-6TX8zVv9qV1uxU8IkxyfllMZAMFAT66WZvXwPAEYPm4=";
         };
         meta = {
           description = "Ansible language support";
