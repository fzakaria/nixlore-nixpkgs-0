From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-grpc-java: 1.84.1 -> 1.85.1
Date: Thu, 22 Oct 2026 23:10:48 +0000
Message-ID: <577561.patch.17184e54b131@nixpkgs.nixlore.dev>
In-Reply-To: <577561@nixpkgs.nixlore.dev>
References: <577561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577561/commits/17184e54b1319e15f6eb216cb17be97780629eb6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11053ba69a0b7fd4c99ac2c63a424253872f59bb)
---
 pkgs/by-name/pr/protoc-gen-grpc-java/data.nix | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-grpc-java/data.nix b/pkgs/by-name/pr/protoc-gen-grpc-java/data.nix
index 6fe839bcea75..e680fab13e61 100644
--- a/pkgs/by-name/pr/protoc-gen-grpc-java/data.nix
+++ b/pkgs/by-name/pr/protoc-gen-grpc-java/data.nix
@@ -1,14 +1,14 @@
 {
-  version = "1.84.1";
+  version = "1.85.1";
   hashes = {
-    linux-aarch_64 = "sha256-Gx5EUj2xBQiNXw5+3FO2XKymsCXHXXlOVNqN9y+eQDs=";
-    linux-ppcle_64 = "sha256-0QDXmHTqzS4fHuC7B+YmnFzDCaUHqp0T1XTKz4hKiDI=";
-    linux-s390_64 = "sha256-3Smte68bNqJj4Q2w1iq2DILTLNcqwFlEAB/unLFilmg=";
-    linux-x86_32 = "sha256-E/QAINeeVMGK+EP8scvHBjnxmu1+s62NsZL57wLnJB0=";
-    linux-x86_64 = "sha256-Gq6RJ48NgYdkGGJxB0jfLBY1gtffChd+VJ99gjipo/4=";
-    osx-aarch_64 = "sha256-ieV9tBgsrGhUDsDaSZYmSbTj5+7eOD7JIjHiy6aODWU=";
-    osx-x86_64 = "sha256-ieV9tBgsrGhUDsDaSZYmSbTj5+7eOD7JIjHiy6aODWU=";
-    windows-x86_32 = "sha256-XPRy9dyyDqDm0+q5OppiimE5/Gy0/nwlA1k7sH7Wqx0=";
-    windows-x86_64 = "sha256-xSGYOkC31sQl7y/kewPTNhoQa1hcWr9hz7P+SwZGmsY=";
+    linux-aarch_64 = "sha256-tk/ycZA/LUcmuiPnbR6pXFzUfzUZz92iwAKTuUKLhoI=";
+    linux-ppcle_64 = "sha256-fz10uxjBXnsHYi5GUFX0bjhd//YaJ/8chNodhaRoc+g=";
+    linux-s390_64 = "sha256-gWTD9AVozeS/qMdrAbe2hlYt6OkOzCCF0O2Y1x6/LMg=";
+    linux-x86_32 = "sha256-1pyqIUkBluNCNZNII3f9Gxy1i3wB3qpwhpFKX/8h4uI=";
+    linux-x86_64 = "sha256-4HAeekfMjkhsYqSr7ezezCrpqMrdZqaQ9aNfVrHUpUA=";
+    osx-aarch_64 = "sha256-5dxD3EwqMRI7bttiKD6Y1yHt2U0hbZRtpWSuZOlvzTs=";
+    osx-x86_64 = "sha256-5dxD3EwqMRI7bttiKD6Y1yHt2U0hbZRtpWSuZOlvzTs=";
+    windows-x86_32 = "sha256-8KKPLezHl4M3iVVXgbEhE82B5XOi1Dkx5qr7C6qLows=";
+    windows-x86_64 = "sha256-PyEMCPdUQfnvZkQURxLaVuMAy/UcWQeidi5zKgdX4JI=";
   };
 }
