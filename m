From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdk11: 11.0.31+0 -> 11.0.31+1
Date: Sun, 22 Mar 2026 10:42:10 +0000
Message-ID: <502168.patch.231178685584@nixpkgs.nixlore.dev>
In-Reply-To: <502168@nixpkgs.nixlore.dev>
References: <502168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502168/commits/23117868558428dc250205b91438fd2c748d6ab5
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #502023
---
 pkgs/development/compilers/openjdk/11/source.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/11/source.json b/pkgs/development/compilers/openjdk/11/source.json
index 46f9910dd5a1..452956fa2257 100644
--- a/pkgs/development/compilers/openjdk/11/source.json
+++ b/pkgs/development/compilers/openjdk/11/source.json
@@ -1,6 +1,6 @@
 {
-  "hash": "sha256-yu0EDwgisr8r/eR/tSb+3vCK722ou0N+vPSArMcEqcA=",
+  "hash": "sha256-l43hcRA2afgwCL4E6czz1Z67hqCoCey4KssQbTRTYiI=",
   "owner": "openjdk",
   "repo": "jdk11u",
-  "rev": "refs/tags/jdk-11.0.31+0"
+  "rev": "refs/tags/jdk-11.0.31+1"
 }
