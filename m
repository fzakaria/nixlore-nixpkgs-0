From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm_1_12: 1.12.1 -> 1.12.2
Date: Thu, 26 Nov 2026 03:12:27 +0000
Message-ID: <593412.patch.d3aba452647b@nixpkgs.nixlore.dev>
In-Reply-To: <593412@nixpkgs.nixlore.dev>
References: <593412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593412/commits/d3aba452647b70b7cde1114bcf96aa577c8e3725
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kanidm/kanidm/releases/tag/v1.12.2
(cherry picked from commit 440b6246ceaf44f57ef12ced0f5a8167b89db2b5)
---
 pkgs/servers/kanidm/1_12.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/kanidm/1_12.nix b/pkgs/servers/kanidm/1_12.nix
index 5880c8bbca55..5a67f25674f5 100644
--- a/pkgs/servers/kanidm/1_12.nix
+++ b/pkgs/servers/kanidm/1_12.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  version = "1.12.1";
-  hash = "sha256-Yo86V8WXmJV8UyJmtg1AZLjzEqoxSW75f+NiWe73id0=";
-  cargoHash = "sha256-Fwdh2YuwJnJVx1htYcHA3HT03Buoxb1eIV1WCbHmoME=";
+  version = "1.12.2";
+  hash = "sha256-VzK2ucKyZIxuMur3uNvAXgDWYVLqkfbi7VftrDAqD3Y=";
+  cargoHash = "sha256-gd+lUaV7ree5AenpBS5HjkqEEnN7NTFlXLDN82YAl+g=";
 }
