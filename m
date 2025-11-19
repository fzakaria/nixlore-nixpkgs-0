From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm_1_8: 1.8.0 -> 1.8.1
Date: Wed, 19 Nov 2025 17:19:49 +0000
Message-ID: <463247.patch.68b50b466cf9@nixpkgs.nixlore.dev>
In-Reply-To: <463247@nixpkgs.nixlore.dev>
References: <463247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463247/commits/68b50b466cf923ad8de7db977e520cfcb94a721a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kanidm/kanidm/releases/tag/v1.8.1
---
 pkgs/servers/kanidm/1_8.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/kanidm/1_8.nix b/pkgs/servers/kanidm/1_8.nix
index 3a15eab524eb..aaeeb0fee177 100644
--- a/pkgs/servers/kanidm/1_8.nix
+++ b/pkgs/servers/kanidm/1_8.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  version = "1.8.0";
-  hash = "sha256-KDXiveeAIsWJLJWhqSUBJjd6bDnww046XKd+iXrWJO0=";
-  cargoHash = "sha256-UDEOXOjfLTEd9j5ey+lbIAS1bAm+JgzIN9LTbYfHdB8=";
+  version = "1.8.1";
+  hash = "sha256-IOAIt1fwpLdYlcmwvLDxtd+XnhVwGQVFh7vibfbSjPE=";
+  cargoHash = "sha256-skNYdWLqv8pg13LgbMdM217i9Ci4OBa+/niAcUNVVZk=";
 }
