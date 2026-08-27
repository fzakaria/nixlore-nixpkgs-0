From: "Linus Warnatz" <linus@libewa.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add libewa
Date: Thu, 27 Aug 2026 12:02:58 +0000
Message-ID: <557028.patch.d1750d2f6984@nixpkgs.nixlore.dev>
In-Reply-To: <557028@nixpkgs.nixlore.dev>
References: <557028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557028/commits/d1750d2f6984f454c465689ae909be4507d6838e
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 331e80e39beb..e8a76302ed78 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16168,6 +16168,13 @@
     githubId = 4238928;
     name = "liberodark";
   };
+  libewa = {
+    email = "linus@libewa.xyz";
+    github = "libewa";
+    githubId = 67926131;
+    name = "Linus Warnatz";
+    keys = [ { fingerprint = "EBD0 29E0 73D2 959A 9DC1  A74A 7BCA 3874 C2A0 475C"; } ];
+  };
   libjared = {
     email = "jared@perrycode.com";
     github = "hypevhs";
