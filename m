From: "Mohammad Rafiq" <rafiq@rrv.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add rrvsh
Date: Sun, 16 Nov 2025 16:13:24 +0000
Message-ID: <462287.patch.6ed760b4e931@nixpkgs.nixlore.dev>
In-Reply-To: <462287@nixpkgs.nixlore.dev>
References: <462287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462287/commits/6ed760b4e931ccdd4cd607cf744d418d49350167
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2bf8b3069d0d..d407e231cd06 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22682,6 +22682,12 @@
     keys = [ { fingerprint = "7DCA 5615 8AB2 621F 2F32  9FF4 1C7C E491 479F A273"; } ];
     name = "Rahul Butani";
   };
+  rrvsh = {
+    email = "rafiq@rrv.sh";
+    github = "rrvsh";
+    githubId = 20300874;
+    name = "Mohammad Rafiq";
+  };
   rseichter = {
     email = "nixos.org@seichter.de";
     github = "rseichter";
