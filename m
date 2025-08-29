From: "fmbearmf" <77757734+fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add bearfm
Date: Fri, 29 Aug 2025 09:41:06 +0000
Message-ID: <438196.patch.1a5485027b4b@nixpkgs.nixlore.dev>
In-Reply-To: <438196@nixpkgs.nixlore.dev>
References: <438196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438196/commits/1a5485027b4b6a36114b62593f804355197415d0
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b1735ce93e59..c211026b08b2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3039,6 +3039,13 @@
     github = "beardhatcode";
     githubId = 662538;
   };
+  bearfm = {
+    name = "Bear";
+    github = "fmbearmf";
+    githubId = 77757734;
+    email = "close.line3633@fastmail.com";
+    keys = [ { fingerprint = "FAD9F10819FA179515CD1B9FAFD359B057CEEE04"; } ];
+  };
   beeb = {
     name = "Valentin Bersier";
     email = "hi@beeb.li";
