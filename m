From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Mon, 16 Feb 2026 19:51:47 +0000
Message-ID: <491131.patch.9b5ca975c8b7@nixpkgs.nixlore.dev>
In-Reply-To: <491131@nixpkgs.nixlore.dev>
References: <491131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491131/commits/9b5ca975c8b748607b355387fc50a796772debd4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/github-teams.json | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index eb2d6bfd24c7..d6fadbefea60 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -196,7 +196,6 @@
       "Moraxyc": 69713071,
       "Prince213": 25235514,
       "Samasaur1": 30577766,
-      "Sciencentistguy": 4983935,
       "Steven0351": 24440751,
       "afh": 16507,
       "azuwis": 9315,
@@ -220,6 +219,7 @@
       "gshpychka": 23005347,
       "hexagonal-sun": 222664,
       "heywoodlh": 18178614,
+      "iamanaws": 78835633,
       "isabelroses": 71222764,
       "jonhermansen": 660911,
       "juliusrickert": 5007494,
@@ -248,6 +248,7 @@
       "samrose": 115821,
       "sarahec": 11277967,
       "shaunsingh": 71196912,
+      "shunueda": 62182668,
       "sikmir": 688044,
       "siraben": 8219659,
       "siriobalmelli": 23038812,
@@ -636,6 +637,7 @@
       "djacu": 7043297
     },
     "members": {
+      "Sigmanificient": 53050011,
       "flyfloh": 74379,
       "thilobillerbeck": 7442383
     },
@@ -916,6 +918,16 @@
     },
     "name": "SDL"
   },
+  "security-review": {
+    "description": "Reviews changes to core packages for Nixpkgs security vulnerabilities: https://github.com/NixOS/nixpkgs/issues/494349",
+    "id": 16430758,
+    "maintainers": {
+      "balsoft": 18467667,
+      "infinisil": 20525370
+    },
+    "members": {},
+    "name": "Security review"
+  },
   "static": {
     "description": "People interested in static builds (creation of `.a` files, fully static executables, etc.) and keeping them working",
     "id": 5906550,
