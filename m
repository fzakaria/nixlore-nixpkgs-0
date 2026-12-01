From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.styled-components.vscode-styled-components: 1.7.8 -> 1.8.0
Date: Tue, 01 Dec 2026 07:35:14 +0000
Message-ID: <595986.patch.f16457a8f24b@nixpkgs.nixlore.dev>
In-Reply-To: <595986@nixpkgs.nixlore.dev>
References: <595986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595986/commits/f16457a8f24bb3e6abf9148bc9878d454ef01171
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 2e3be2da5f02..25cea9bcbdb9 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4602,8 +4602,8 @@ let
         mktplcRef = {
           name = "vscode-styled-components";
           publisher = "styled-components";
-          version = "1.7.8";
-          hash = "sha256-VoLAjBcAizTxd+BHwXoNSlSxqXno3PjVxaickLCtnsw=";
+          version = "1.8.0";
+          hash = "sha256-L9HgQqQgoTJh/58mwHS2Q040uYJf66SsCar72IIGGdA=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/styled-components.vscode-styled-components/changelog";
