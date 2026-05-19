From: "etwas" <ein@etwas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdbus-cpp_2: 2.2.1 -> 2.3.1
Date: Tue, 19 May 2026 14:54:59 +0000
Message-ID: <521968.patch.eaba4e634800@nixpkgs.nixlore.dev>
In-Reply-To: <521968@nixpkgs.nixlore.dev>
References: <521968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521968/commits/eaba4e634800942498177796c9a52503a7d0b323
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sdbus-cpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/sdbus-cpp/default.nix b/pkgs/development/libraries/sdbus-cpp/default.nix
index 5c1bb3a1e9eb..a56f89fdabbd 100644
--- a/pkgs/development/libraries/sdbus-cpp/default.nix
+++ b/pkgs/development/libraries/sdbus-cpp/default.nix
@@ -67,7 +67,7 @@ in
   };
 
   sdbus-cpp_2 = generic {
-    version = "2.2.1";
-    hash = "sha256-uC31StWk3qATPyshX7MkwrxEcBASeIv4e5/jtgzZzMQ=";
+    version = "2.3.1";
+    hash = "sha256-TuvdMmcA9LjsLJqiNjXyvTq4PZr7Gxi5GISwMlKkdGY=";
   };
 }
