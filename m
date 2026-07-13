From: =?utf-8?q?Mart=C3=ADn_Cigorraga?= <cig0.github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: cig0 -> add signing key
Date: Mon, 13 Jul 2026 02:24:11 +0000
Message-ID: <541288.patch.d7c15fad772c@nixpkgs.nixlore.dev>
In-Reply-To: <541288@nixpkgs.nixlore.dev>
References: <541288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541288/commits/d7c15fad772cba0fe0230b5cc137f8109dc8f168
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b49b749a9fd5..2ac19048fb5e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5140,6 +5140,7 @@
   cig0 = {
     name = "Martín Cigorraga";
     email = "cig0.github@gmail.com";
+    keys = [ { fingerprint = "930B 4748 EB80 91AE D884 B65C 7C76 8537 85C1 1614"; } ];
     github = "cig0";
     githubId = 394089;
   };
