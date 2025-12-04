From: "not a cow" <agielow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add not-a-cowfr
Date: Thu, 04 Dec 2025 01:58:01 +0000
Message-ID: <467688.patch.25a039e154e8@nixpkgs.nixlore.dev>
In-Reply-To: <467688@nixpkgs.nixlore.dev>
References: <467688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467688/commits/25a039e154e8af49e9d0250f287c0beba8978532
X-GitHub-Login: not-a-cowfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9793aafd94f5..d89baf28a0fa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20369,6 +20369,14 @@
     github = "nosewings";
     githubId = 24929858;
   };
+  not-a-cowfr = {
+    name = "Andrew Gielow";
+    email = "agielow@proton.me";
+    matrix = "@not_a_cow:matrix.org";
+    github = "not-a-cowfr";
+    githubId = 104355555;
+    keys = [ { fingerprint = "F12A 919F F114 4D6B 8DB1  C1F9 9904 0443 A109 A94F"; } ];
+  };
   not-my-segfault = {
     email = "michal@tar.black";
     matrix = "@michal:tar.black";
