From: "RemuSalminen" <remumooses.salminen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mooses
Date: Sun, 26 Apr 2026 22:19:11 +0000
Message-ID: <513801.patch.07a545fbb8e9@nixpkgs.nixlore.dev>
In-Reply-To: <513801@nixpkgs.nixlore.dev>
References: <513801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513801/commits/07a545fbb8e911be9def55d19def923df4ce00e2
X-GitHub-Login: RemuSalminen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 31256e1a9b17..5eaf239d8811 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18317,6 +18317,11 @@
     githubId = 3579600;
     name = "Jacob Moody";
   };
+  mooses = {
+    name = "Remu Salminen";
+    github = "RemuSalminen";
+    githubId = 85031022;
+  };
   moosingin3space = {
     email = "moosingin3space@gmail.com";
     github = "moosingin3space";
