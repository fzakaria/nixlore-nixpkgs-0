From: =?utf-8?q?Dobri=C8=99an_Rare=C8=99_Florin?= <rares.dobrisan+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ndi-6: edit at 6.2.1.0
Date: Mon, 02 Feb 2026 19:06:06 +0000
Message-ID: <486360.patch.a07da985234a@nixpkgs.nixlore.dev>
In-Reply-To: <486360@nixpkgs.nixlore.dev>
References: <486360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486360/commits/a07da985234aa50ad3516bb866df81b0b3ed138c
X-GitHub-Login: The-Bober
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changed the hash for ndi-6 as it errors out during updates for incorrect hash
---
 pkgs/by-name/nd/ndi-6/version.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nd/ndi-6/version.json b/pkgs/by-name/nd/ndi-6/version.json
index 3e21f17ec6bd..1cd937d9ef52 100644
--- a/pkgs/by-name/nd/ndi-6/version.json
+++ b/pkgs/by-name/nd/ndi-6/version.json
@@ -1 +1 @@
-{"hash": "sha256:0bdf66264527f8be37fa22eddd2b8514b9868a58a4d83f80a07dbeb479ee14d4", "version": "6.2.1.0"}
+{"hash": "sha256:bae544649fbda6bab8e7695d34ed171611b11e610c919da8fff673a67071fda8", "version": "6.2.1.0"}
