From: "Chemaclass" <chemaclass@outlook.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add Chemaclass
Date: Wed, 28 Oct 2026 21:02:58 +0000
Message-ID: <580230.patch.20f5c5bfa258@nixpkgs.nixlore.dev>
In-Reply-To: <580230@nixpkgs.nixlore.dev>
References: <580230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580230/commits/20f5c5bfa2580a5978d64790f18b220909a22f04
X-GitHub-Login: Chemaclass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 56b5860ff0a4..62a8f489c523 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5178,6 +5178,12 @@
     githubId = 1689801;
     name = "Mikhail Chekan";
   };
+  Chemaclass = {
+    github = "Chemaclass";
+    githubId = 5256287;
+    name = "Jose M. Valera Reales";
+    keys = [ { fingerprint = "56D5 D60B 0934 0999 199C  3750 E51B 5BF4 5F85 D160"; } ];
+  };
   chemonke = {
     email = "nixpkgs@chemonke.ch";
     github = "chemonke";
