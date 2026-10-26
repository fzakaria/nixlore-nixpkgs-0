From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] comet-gog: 0.3.2 -> 0.4.0
Date: Mon, 26 Oct 2026 15:46:40 +0000
Message-ID: <579284.patch.759e185145d3@nixpkgs.nixlore.dev>
In-Reply-To: <579284@nixpkgs.nixlore.dev>
References: <579284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579284/commits/759e185145d3dbdaf5995d74df324fb0fbec80ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comet-gog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comet-gog/package.nix b/pkgs/by-name/co/comet-gog/package.nix
index ed800f78df21..fa83cc27e376 100644
--- a/pkgs/by-name/co/comet-gog/package.nix
+++ b/pkgs/by-name/co/comet-gog/package.nix
@@ -15,9 +15,9 @@
 let
   versionInfoTable = {
     "latest" = {
-      version = "0.3.2";
-      srcHash = "sha256-DUkeOkUf9roZGKqdjoy/DfUL1OrVfSVjMhEvfACLEoo=";
-      cargoHash = "sha256-AiBoM7rywsuokz/fmLmye630N+t1GtwZsxkmtlH5MI8=";
+      version = "0.4.0";
+      srcHash = "sha256-FewXNGhEjqj8mvzaRCqsgejzwnTlCUdRJPuoYg8IuK0=";
+      cargoHash = "sha256-GVXvUsKt314svSeP78+eXt7LoVzI5c/qbvOeQPFHn3o=";
     };
     # version pin that is compatible with heroic
     "heroic" = {
