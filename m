From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm_1_12: 1.12.2 -> 1.12.3
Date: Tue, 08 Dec 2026 10:46:08 +0000
Message-ID: <599180.patch.9409d59b39a3@nixpkgs.nixlore.dev>
In-Reply-To: <599180@nixpkgs.nixlore.dev>
References: <599180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599180/commits/9409d59b39a3296e32c1f8785f212b63e721a78b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kanidm/kanidm/releases/tag/v1.12.3
(cherry picked from commit b04288efc86cb9404d0c0831c4091b8f595633ef)
---
 pkgs/servers/kanidm/1_12.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/kanidm/1_12.nix b/pkgs/servers/kanidm/1_12.nix
index 5a67f25674f5..e7177991712c 100644
--- a/pkgs/servers/kanidm/1_12.nix
+++ b/pkgs/servers/kanidm/1_12.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  version = "1.12.2";
-  hash = "sha256-VzK2ucKyZIxuMur3uNvAXgDWYVLqkfbi7VftrDAqD3Y=";
-  cargoHash = "sha256-gd+lUaV7ree5AenpBS5HjkqEEnN7NTFlXLDN82YAl+g=";
+  version = "1.12.3";
+  hash = "sha256-68CsQAeJn5jaujj2o33qNDN5UP6bNQp7NT8uSZO0c4c=";
+  cargoHash = "sha256-8MbZTfZ9v7ZeYgtiInQJVyvu5Qzwwx+K4SS2BI0UJio=";
 }
