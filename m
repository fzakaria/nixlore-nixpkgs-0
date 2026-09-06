From: "Abus" <git@abus.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add abus-sh
Date: Sun, 06 Sep 2026 21:15:31 +0000
Message-ID: <560694.patch.9fa730075a98@nixpkgs.nixlore.dev>
In-Reply-To: <560694@nixpkgs.nixlore.dev>
References: <560694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560694/commits/9fa730075a989f924bc46c1f417ac3bd5a33eaf3
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6f3daf6588eb..429bc86b9167 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -584,6 +584,13 @@
     githubId = 2321000;
     name = "Abdurrahman Hussain";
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
