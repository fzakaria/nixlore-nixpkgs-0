From: "tsih" <tsih@tsih.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] maintainers: add asiantuntija
Date: Mon, 20 Apr 2026 13:15:22 +0000
Message-ID: <511735.patch.a0d5267c5768@nixpkgs.nixlore.dev>
In-Reply-To: <511735@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735/commits/a0d5267c576846cd312332d793baa4594e108819
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 28211810b4aa..afe5bbe26182 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2588,6 +2588,11 @@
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
