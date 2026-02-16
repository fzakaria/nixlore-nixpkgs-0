From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] kanidm_1_8: 1.8.5 -> 1.8.6
Date: Mon, 16 Feb 2026 12:13:06 +0000
Message-ID: <491013.patch.49f092c014d8@nixpkgs.nixlore.dev>
In-Reply-To: <491013@nixpkgs.nixlore.dev>
References: <491013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491013/commits/49f092c014d8f473b2bb781c06ff14fafd59d734
X-GitHub-Login: Goldmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kanidm/kanidm/releases/tag/v1.8.6
(cherry picked from commit 8a3b6dd6a8124f72546f244e03db7e634a8797bc)
---
 pkgs/servers/kanidm/1_8.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/kanidm/1_8.nix b/pkgs/servers/kanidm/1_8.nix
index 8f2d586cc91c..f6b401d06c62 100644
--- a/pkgs/servers/kanidm/1_8.nix
+++ b/pkgs/servers/kanidm/1_8.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  version = "1.8.5";
-  hash = "sha256-lJX/eObXi468iFOzeFjAnNkPiQ8VbBnfqD1518LDm2s=";
-  cargoHash = "sha256-LjlXd2zJ2eXr/dyCsbwlzv3Qntg2b0mudtWGtc0V7Lc=";
+  version = "1.8.6";
+  hash = "sha256-+NZs8HHHmWGmlNNymIlbV7E28RiaGLmvtZkCWZJQvMk=";
+  cargoHash = "sha256-NKCQRIxvWAT5saMO85noYZtm7h0OPFhWFqudvkQPYTE=";
 }
