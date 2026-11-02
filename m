From: "Kan-Ru Chen" <kanru@kanru.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add kanru
Date: Mon, 02 Nov 2026 14:05:00 +0000
Message-ID: <582240.patch.1211d150dd89@nixpkgs.nixlore.dev>
In-Reply-To: <582240@nixpkgs.nixlore.dev>
References: <582240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582240/commits/1211d150dd896e23af24eb107312b60befefb944
X-GitHub-Login: kanru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ccfecbf21e61..49be8d88e08f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14886,6 +14886,14 @@
     github = "KangaZero";
     githubId = 107836643;
   };
+  kanru = {
+    name = "Kan-Ru Chen";
+    github = "kanru";
+    githubId = 17571;
+    email = "kanru@kanru.info";
+    matrix = "@kanru:wara.tw";
+    keys = [ { fingerprint = "374F F2AD 0A12 935F D0B0  C84F 1B13 2E01 CEC6 AD46"; } ];
+  };
   kaptcha0 = {
     name = "J'C Kabunga";
     github = "kaptcha0";
