From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm_1_8: 1.8.1 -> 1.8.3
Date: Fri, 28 Nov 2025 18:16:49 +0000
Message-ID: <466012.patch.de3adbe08abe@nixpkgs.nixlore.dev>
In-Reply-To: <466012@nixpkgs.nixlore.dev>
References: <466012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466012/commits/de3adbe08abe5cf02be676b36d24b53746325aa8
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kanidm/kanidm/releases/tag/v1.8.3
---
 pkgs/servers/kanidm/1_8.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/kanidm/1_8.nix b/pkgs/servers/kanidm/1_8.nix
index aaeeb0fee177..9c07ec416111 100644
--- a/pkgs/servers/kanidm/1_8.nix
+++ b/pkgs/servers/kanidm/1_8.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  version = "1.8.1";
-  hash = "sha256-IOAIt1fwpLdYlcmwvLDxtd+XnhVwGQVFh7vibfbSjPE=";
-  cargoHash = "sha256-skNYdWLqv8pg13LgbMdM217i9Ci4OBa+/niAcUNVVZk=";
+  version = "1.8.3";
+  hash = "sha256-B4X5JtD1unfKUwMZVcZvFXfVcCjJ520YS79tVun8WrA=";
+  cargoHash = "sha256-PPAa1gH7MA8CHLCXF6k+tgMpfbVTyHGyKL7ZeR8nLpw=";
 }
