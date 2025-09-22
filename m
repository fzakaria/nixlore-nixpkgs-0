From: "Abus" <git@abus.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add abus-sh
Date: Mon, 22 Sep 2025 06:05:53 +0000
Message-ID: <445149.patch.f61d99772c71@nixpkgs.nixlore.dev>
In-Reply-To: <445149@nixpkgs.nixlore.dev>
References: <445149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445149/commits/f61d99772c71ade29e169797892421973574a463
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4adac94f9526..61ba7e9f41d6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -485,6 +485,13 @@
     githubId = 2321000;
     name = "Ruslan Babayev";
   };
+  abus-sh = {
+    email = "git@abus.sh";
+    github = "abus-sh";
+    githubId = 58699376;
+    name = "Abus";
+    keys = [ { fingerprint = "E067 7933 2AD2 D3D2 2498  9136 5CA4 ADDB 1AE3 1E49"; } ];
+  };
   abustany = {
     email = "adrien@bustany.org";
     github = "abustany";
