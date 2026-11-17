From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] maintainers: add yogthos as maintainer
Date: Tue, 17 Nov 2026 02:22:53 +0000
Message-ID: <589285.patch.97b5f3e02539@nixpkgs.nixlore.dev>
In-Reply-To: <589285@nixpkgs.nixlore.dev>
References: <589285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589285/commits/97b5f3e02539888ced99a0f93703d169261bec22
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 256a8159ab4b..b7358a8c24ec 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -32715,6 +32715,12 @@
       { fingerprint = "D2A8 A906 ACA7 B6D6 575E 9A2F 3A49 5054 6EA6 9E5C"; }
     ];
   };
+  yogthos = {
+    email = "dmitri.sotnikov@gmail.com";
+    github = "yogthos";
+    githubId = 121208;
+    name = "Dmitri Sotnikov";
+  };
   yoquec = {
     email = "alvaro.viejo@yoquec.com";
     github = "yoquec";
