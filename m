From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.k{guiaddons,irigami,service}: 6.23.0 -> 6.23.1
Date: Sun, 08 Mar 2026 07:29:41 +0000
Message-ID: <497830.patch.057aa8b485de@nixpkgs.nixlore.dev>
In-Reply-To: <497830@nixpkgs.nixlore.dev>
References: <497830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497830/commits/057aa8b485de23262ecc632a24dc7a55f77b83f1
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes for a number of crashing bugs in 6.23.0
---
 pkgs/kde/generated/sources/frameworks.json | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/kde/generated/sources/frameworks.json b/pkgs/kde/generated/sources/frameworks.json
index dc5eed86612e..b9b2b1d48f9c 100644
--- a/pkgs/kde/generated/sources/frameworks.json
+++ b/pkgs/kde/generated/sources/frameworks.json
@@ -145,9 +145,9 @@
     "hash": "sha256-V2AzDorrgVQsRMlMJsEJ90t4V8fGuVPWjTTnB5tt9ww="
   },
   "kguiaddons": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kguiaddons-6.23.0.tar.xz",
-    "hash": "sha256-ucWtn9j9iu/yrgGxMXoNrTAR5CWeUOTy5Whf7gAEe0g="
+    "version": "6.23.1",
+    "url": "mirror://kde/stable/frameworks/6.23/kguiaddons-6.23.1.tar.xz",
+    "hash": "sha256-ZSnIiUWrIWNU2pdepluYbakm3cgtaJVw3D7eA87a+/o="
   },
   "kholidays": {
     "version": "6.23.0",
@@ -180,9 +180,9 @@
     "hash": "sha256-Yp5Z8PAHuKGfxtr045pQQ7MPVl7rUBBIEmQiUG0065c="
   },
   "kirigami": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kirigami-6.23.0.tar.xz",
-    "hash": "sha256-jcKNQGvgbTYNR+gBPhPWM7jCz7A2B/SQKbtF/9vSiRA="
+    "version": "6.23.1",
+    "url": "mirror://kde/stable/frameworks/6.23/kirigami-6.23.1.tar.xz",
+    "hash": "sha256-X2E0q0wA50WtWifK7l+5pBedOv8Du5cqzAZ8WX9Z95Y="
   },
   "kitemmodels": {
     "version": "6.23.0",
@@ -250,9 +250,9 @@
     "hash": "sha256-oC2zDvjJh7rmf0Uo78iRdHPgtSFrkVQaK3QYao/mdE8="
   },
   "kservice": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kservice-6.23.0.tar.xz",
-    "hash": "sha256-79Vr9o/i/rGTmgUFYuQD2WJKdOuV3HwmTDgGgAz7LVM="
+    "version": "6.23.1",
+    "url": "mirror://kde/stable/frameworks/6.23/kservice-6.23.1.tar.xz",
+    "hash": "sha256-BRraRQrjNIQPbjb9gXKVk95qnXFSNy+sd7LXwCtYPc0="
   },
   "kstatusnotifieritem": {
     "version": "6.23.0",
