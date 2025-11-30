From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hello-go: bump go version
Date: Sun, 30 Nov 2025 02:47:26 +0000
Message-ID: <466462.patch.0085dba62a35@nixpkgs.nixlore.dev>
In-Reply-To: <466462@nixpkgs.nixlore.dev>
References: <466462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466462/commits/0085dba62a358855d5188efef7a4c6a919bd840b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hello-go/src/go.mod | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hello-go/src/go.mod b/pkgs/by-name/he/hello-go/src/go.mod
index 4dc8dec9f4d0..d66551163c90 100644
--- a/pkgs/by-name/he/hello-go/src/go.mod
+++ b/pkgs/by-name/he/hello-go/src/go.mod
@@ -1,3 +1,3 @@
 module hello-go
 
-go 1.22.7
+go 1.25.4
