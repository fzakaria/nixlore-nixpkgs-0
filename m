From: "Julius Kreutz" <julius@kreutz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add juliuskreutz
Date: Fri, 28 Nov 2025 15:03:22 +0000
Message-ID: <465960.patch.acf78d0a2132@nixpkgs.nixlore.dev>
In-Reply-To: <465960@nixpkgs.nixlore.dev>
References: <465960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465960/commits/acf78d0a2132e3dffdb9d42053326b2306296ddd
X-GitHub-Login: juliuskreutz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index da66dd850817..13dc42b8345b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13137,6 +13137,13 @@
     github = "JuliusFreudenberger";
     githubId = 13383409;
   };
+  juliuskreutz = {
+    name = "Julius Kreutz";
+    email = "julius@kreutz.dev";
+    github = "juliuskreutz";
+    githubId = 47820349;
+    keys = [ { fingerprint = "EBE7 5BC0 5820 6BC9 F440  895F F7D6 E464 4ACD 05A4"; } ];
+  };
   juliusrickert = {
     email = "nixpkgs@juliusrickert.de";
     github = "juliusrickert";
