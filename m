From: "tylerstyle" <tylerstyle.de@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add kryoseu
Date: Wed, 09 Dec 2026 19:30:58 +0000
Message-ID: <599991.patch.01f1c6551d17@nixpkgs.nixlore.dev>
In-Reply-To: <599991@nixpkgs.nixlore.dev>
References: <599991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599991/commits/01f1c6551d176249d7c9378a57403dc57c9d80e5
X-GitHub-Login: tylerstyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0952666127d0..0502344ec0b9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16261,6 +16261,11 @@
     email = "dev@michaelpetersen.io";
     githubId = 72793125;
   };
+  kryoseu = {
+    github = "kryoseu";
+    githubId = 200557503;
+    name = "Kulana Kryoseu";
+  };
   krzaczek = {
     name = "Pawel Krzaczkowski";
     email = "pawel@printu.pl";
