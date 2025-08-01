From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm_1_6: 1.6.4 -> 1.7.0
Date: Fri, 01 Aug 2025 08:07:10 +0000
Message-ID: <430054.patch.d37a0de7537e@nixpkgs.nixlore.dev>
In-Reply-To: <430054@nixpkgs.nixlore.dev>
References: <430054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430054/commits/d37a0de7537ed6dd9a06be23e82d109bf2a68d67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanidm/1_6.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kanidm/1_6.nix b/pkgs/by-name/ka/kanidm/1_6.nix
index b7ebd14a9d2c..46a181e733c2 100644
--- a/pkgs/by-name/ka/kanidm/1_6.nix
+++ b/pkgs/by-name/ka/kanidm/1_6.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "1.6.4";
-  hash = "sha256-ui3w1HDHXHARsjQ3WtJfZbM7Xgg3ODnUneXJMQwaOMw=";
-  cargoHash = "sha256-KJGELBzScwsLd6g3GR9Vk0nfDU2EjZBfXwlXJ+bZb1k=";
+  version = "1.7.0";
+  hash = "sha256-JM5C0tCvo4Lq06bqil8M35YnFMoQFjzA/J30gZOs4fU=";
+  cargoHash = "sha256-VmZk6gNRX556b+tf4pIxvuFh+58zVJbvZ5/P/z6BMFw=";
   patchDir = ./patches/1_6;
 }
