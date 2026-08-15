From: "tsih" <tsih@tsih.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add asiantuntija
Date: Sat, 15 Aug 2026 06:28:31 +0000
Message-ID: <552895.patch.005fd97542e6@nixpkgs.nixlore.dev>
In-Reply-To: <552895@nixpkgs.nixlore.dev>
References: <552895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552895/commits/005fd97542e68713b499acff491358b248d9405f
X-GitHub-Login: asiantuntija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ed1f2c3b5540..b60283613830 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2582,6 +2582,11 @@
     name = "Mariia Holovata";
     keys = [ { fingerprint = "409D 201E 9450 8732 A49E  D0FC 6BDA F874 0068 08DF"; } ];
   };
+  asiantuntija = {
+    github = "asiantuntija";
+    githubId = 8327991;
+    name = "Asiantuntija";
+  };
   asimpson = {
     email = "adam@adamsimpson.net";
     github = "asimpson";
