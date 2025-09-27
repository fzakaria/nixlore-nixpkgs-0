From: "hackeryarn" <artemchernyak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add hackeryarn
Date: Sat, 27 Sep 2025 18:33:30 +0000
Message-ID: <446727.patch.51bf164bab2f@nixpkgs.nixlore.dev>
In-Reply-To: <446727@nixpkgs.nixlore.dev>
References: <446727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446727/commits/51bf164bab2fb4b5b4693d5bd7bcf5168d487182
X-GitHub-Login: hackeryarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b22273ebd87..4cb7de14facb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9866,6 +9866,13 @@
     github = "hacker1024";
     githubId = 20849728;
   };
+  hackeryarn = {
+    name = "Artem Chernyak";
+    email = "artem@smallercircles.net";
+    github = "hackeryarn";
+    githubId = 827709;
+    keys = [ { fingerprint = "1385 FB6A 82C2 4630 023E  9AE2 5F62 AEDC 40AE 8C1C"; } ];
+  };
   hadilq = {
     name = "Hadi Lashkari Ghouchani";
     email = "hadilq.dev@gmail.com";
