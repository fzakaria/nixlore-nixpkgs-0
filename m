From: "bradleyjones" <jones.bradley@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add bradleyjones
Date: Thu, 20 Nov 2025 18:05:19 +0000
Message-ID: <463531.patch.9f21a16b743c@nixpkgs.nixlore.dev>
In-Reply-To: <463531@nixpkgs.nixlore.dev>
References: <463531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463531/commits/9f21a16b743c59f4712100b960c01fb5696ee6ba
X-GitHub-Login: bradleyjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: bradleyjones <jones.bradley@me.com>
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4c9c963d7a66..50d9d827d21c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3747,6 +3747,13 @@
     githubId = 4621;
     name = "Brad Ediger";
   };
+  bradleyjones = {
+    email = "jones.bradley@me.com";
+    github = "bradleyjones";
+    githubId = 2159185;
+    name = "Bradley Jones";
+    keys = [ { fingerprint = "FE6E 9D7A 6ECC C6E7 8F7B  F166 3A0E 7022 EBAD D1AA"; } ];
+  };
   brahyerr = {
     name = "Bryant Pham";
     email = "bp@1829847@gmail.com";
