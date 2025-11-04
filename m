From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_clickhouse:_25.9.4.58_=E2=86=92_25.10.1.3832?=
Date: Tue, 04 Nov 2025 00:51:09 +0000
Message-ID: <458300.patch.6f2d3bf39609@nixpkgs.nixlore.dev>
In-Reply-To: <458300@nixpkgs.nixlore.dev>
References: <458300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458300/commits/6f2d3bf396091e4577c43bcd884eccb284f81f2d
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index 6752d05e2f9f..c787f82df7aa 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "25.9.4.58-stable";
-  rev = "08afb4f28eefe01513442c3647a2e00b703d5922";
-  hash = "sha256-HRbqVSyDuvhkv0+PSgps9AXKdLlukrLA65OLx5gZ3c0=";
+  version = "25.10.1.3832-stable";
+  rev = "f95c1af632a1c4fb9c69a501d05ae04a393b8f81";
+  hash = "sha256-UqdwZRJWMo2KTlZ1W3MnbXg1EhK/ifjQRciPcWiFYTk=";
   lts = false;
 }
