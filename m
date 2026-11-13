From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm_1_12: 1.12.0 -> 1.12.1
Date: Fri, 13 Nov 2026 10:00:29 +0000
Message-ID: <587589.patch.5de15dcc653f@nixpkgs.nixlore.dev>
In-Reply-To: <587589@nixpkgs.nixlore.dev>
References: <587589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587589/commits/5de15dcc653fc0a87a089e8a5aafd309317d542a
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kanidm/kanidm/releases/tag/v1.12.1
---
 pkgs/servers/kanidm/1_12.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/kanidm/1_12.nix b/pkgs/servers/kanidm/1_12.nix
index 69513af1ca59..5880c8bbca55 100644
--- a/pkgs/servers/kanidm/1_12.nix
+++ b/pkgs/servers/kanidm/1_12.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  version = "1.12.0";
-  hash = "sha256-8Pbv/MMx2cOvw49vVGjWKX8a4D8tsqTZRh+drUmUyXo=";
-  cargoHash = "sha256-Ea0gulSb11aQE3LZXxDepiLP2Drt06OjeiXjwyOE+1A=";
+  version = "1.12.1";
+  hash = "sha256-Yo86V8WXmJV8UyJmtg1AZLjzEqoxSW75f+NiWe73id0=";
+  cargoHash = "sha256-Fwdh2YuwJnJVx1htYcHA3HT03Buoxb1eIV1WCbHmoME=";
 }
