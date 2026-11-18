From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime-merge: 2132 -> 2136
Date: Wed, 18 Nov 2026 11:38:01 +0000
Message-ID: <589894.patch.7ee2f0cbcd39@nixpkgs.nixlore.dev>
In-Reply-To: <589894@nixpkgs.nixlore.dev>
References: <589894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589894/commits/7ee2f0cbcd39666760535bfed736857ade767d92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/sublime-merge/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/sublime-merge/default.nix b/pkgs/applications/version-management/sublime-merge/default.nix
index 19f5c279748b..ebcfe3d50767 100644
--- a/pkgs/applications/version-management/sublime-merge/default.nix
+++ b/pkgs/applications/version-management/sublime-merge/default.nix
@@ -5,9 +5,9 @@ let
 in
 {
   sublime-merge = common {
-    buildVersion = "2132";
-    aarch64sha256 = "70KdQ9lqkhFSfWU9fkhuawJpEkj6bkeU+XlLJIGKK54=";
-    x64sha256 = "As7Nj3vrEE6JmN/oZ8e4EzhY+qLpPYja7/FJUjDRs9g=";
+    buildVersion = "2136";
+    aarch64sha256 = "YtEnzifgq/eQWtrTtp7A/7N8W1bLQsYr82islf1IoqM=";
+    x64sha256 = "gwnbtxd2gphEzgYZzWcx/EYNnmhW5O0orEcgWZRgTE0=";
   } { };
 
   sublime-merge-dev = common {
