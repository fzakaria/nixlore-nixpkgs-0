From: "joncorv" <joncorv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add cachebag
Date: Tue, 02 Dec 2025 19:30:56 +0000
Message-ID: <467240.patch.64301975cb57@nixpkgs.nixlore.dev>
In-Reply-To: <467240@nixpkgs.nixlore.dev>
References: <467240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467240/commits/64301975cb57883697a02b9d33cb8385bebf98dc
X-GitHub-Login: joncorv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3d52144b7468..3693d174fcf6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4031,6 +4031,12 @@
       { fingerprint = "1EBC648C64D6045463013B3EB7EFFC271D55DB8A"; }
     ];
   };
+  cachebag = {
+    email = "alhakimiakrmj@gmail.com";
+    github = "cachebag";
+    githubId = 111914307;
+    name = "Akrm Al-Hakimi";
+  };
   CactiChameleon9 = {
     email = "h19xjkkp@duck.com";
     github = "CactiChameleon9";
