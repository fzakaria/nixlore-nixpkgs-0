From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-grpc-java: 1.85.1 -> 1.86.0
Date: Fri, 27 Nov 2026 08:27:26 +0000
Message-ID: <594014.patch.56c3cf022182@nixpkgs.nixlore.dev>
In-Reply-To: <594014@nixpkgs.nixlore.dev>
References: <594014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594014/commits/56c3cf0221820a243f353db5bf75995c91e8c381
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba3e59f65558cda90ce0d90c6b1be0084bdcd777)
---
 pkgs/by-name/pr/protoc-gen-grpc-java/data.nix | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-grpc-java/data.nix b/pkgs/by-name/pr/protoc-gen-grpc-java/data.nix
index e680fab13e61..a8ab94b289d9 100644
--- a/pkgs/by-name/pr/protoc-gen-grpc-java/data.nix
+++ b/pkgs/by-name/pr/protoc-gen-grpc-java/data.nix
@@ -1,14 +1,14 @@
 {
-  version = "1.85.1";
+  version = "1.86.0";
   hashes = {
-    linux-aarch_64 = "sha256-tk/ycZA/LUcmuiPnbR6pXFzUfzUZz92iwAKTuUKLhoI=";
-    linux-ppcle_64 = "sha256-fz10uxjBXnsHYi5GUFX0bjhd//YaJ/8chNodhaRoc+g=";
-    linux-s390_64 = "sha256-gWTD9AVozeS/qMdrAbe2hlYt6OkOzCCF0O2Y1x6/LMg=";
-    linux-x86_32 = "sha256-1pyqIUkBluNCNZNII3f9Gxy1i3wB3qpwhpFKX/8h4uI=";
-    linux-x86_64 = "sha256-4HAeekfMjkhsYqSr7ezezCrpqMrdZqaQ9aNfVrHUpUA=";
-    osx-aarch_64 = "sha256-5dxD3EwqMRI7bttiKD6Y1yHt2U0hbZRtpWSuZOlvzTs=";
-    osx-x86_64 = "sha256-5dxD3EwqMRI7bttiKD6Y1yHt2U0hbZRtpWSuZOlvzTs=";
-    windows-x86_32 = "sha256-8KKPLezHl4M3iVVXgbEhE82B5XOi1Dkx5qr7C6qLows=";
-    windows-x86_64 = "sha256-PyEMCPdUQfnvZkQURxLaVuMAy/UcWQeidi5zKgdX4JI=";
+    linux-aarch_64 = "sha256-KfQuN9GSmmRswe6PukHrsdA8l+L6bzIv+YbKp+DH3XQ=";
+    linux-ppcle_64 = "sha256-ThUV14rynJOfCtzwC0fvqp7mDns9Fm15q0sTR/OL0t0=";
+    linux-s390_64 = "sha256-oLDwaAtE2QAZkVWXXQdtQ4h+hZtZplypkKBuP7v/aJc=";
+    linux-x86_32 = "sha256-WEMGkRdfQZB4ao0JQ0mEwPONuI31fAp+qEqCZvo5OSE=";
+    linux-x86_64 = "sha256-0zcf4ms2gqjGtNdA6NtRLkPLXoDv237+kbaxkbsc4H4=";
+    osx-aarch_64 = "sha256-rmPWhsoIASEDzE9sVT4Ex9Y9YmEEQqz0Qu4yR2+7WwQ=";
+    osx-x86_64 = "sha256-rmPWhsoIASEDzE9sVT4Ex9Y9YmEEQqz0Qu4yR2+7WwQ=";
+    windows-x86_32 = "sha256-S+9HPb/F70oeTqkEFfvvpiNSnNHW6RZQeh/h9DoOkrY=";
+    windows-x86_64 = "sha256-LHwSL+aedXhtWAMlwDmYJ7jhXJdLMWKia4Kn6AlOftU=";
   };
 }
