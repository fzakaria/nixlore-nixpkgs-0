From: "Jenmin Suen" <jenmin.suen@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add jmsuen
Date: Fri, 31 Oct 2025 07:13:39 +0000
Message-ID: <457175.patch.9c324c390ed5@nixpkgs.nixlore.dev>
In-Reply-To: <457175@nixpkgs.nixlore.dev>
References: <457175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457175/commits/9c324c390ed58ed59e2d4febf5d42bebbe34a598
X-GitHub-Login: jmsuen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3197d3c90b29..80d789799389 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12280,6 +12280,13 @@
     githubId = 8900;
     name = "Johan Magnus Jonsson";
   };
+  jmsuen = {
+   name = "Jenmin Suen";
+   email = "jenmin.suen@outlook.com";
+   github = "jmsuen";
+   githubId = 85784679;
+   keys = [{ fingerprint = "557A E33E 80F7 697F 68E0  0C18 A15D 9620 FC95 0747"; }];
+  };
   JManch = {
     email = "jmanch@protonmail.com";
     github = "JManch";
