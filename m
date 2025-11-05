From: "Chuck Boecking" <chuck@chuboe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add cablehead
Date: Wed, 05 Nov 2025 21:26:23 +0000
Message-ID: <458947.patch.36cb593c7168@nixpkgs.nixlore.dev>
In-Reply-To: <458947@nixpkgs.nixlore.dev>
References: <458947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458947/commits/36cb593c716803dec6f2c0eacf54b161d6dea9f9
X-GitHub-Login: cboecking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index abe14e72f668..935ad2bc6124 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4031,6 +4031,12 @@
       { fingerprint = "1EBC648C64D6045463013B3EB7EFFC271D55DB8A"; }
     ];
   };
+  cablehead = {
+    email = "andy@thecablelounge.com";
+    github = "cablehead";
+    githubId = 1394;
+    name = "Andy Gayton";
+  };
   CactiChameleon9 = {
     email = "h19xjkkp@duck.com";
     github = "CactiChameleon9";
