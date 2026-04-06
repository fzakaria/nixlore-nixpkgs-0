From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] release-notes: add wsjtx note
Date: Mon, 06 Apr 2026 02:14:36 +0000
Message-ID: <507145.patch.b9b29a144417@nixpkgs.nixlore.dev>
In-Reply-To: <507145@nixpkgs.nixlore.dev>
References: <507145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507145/commits/b9b29a144417e24768c777bf83c2170e1d7e6578
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 32ef54ff4771..8b9a439a32a9 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -268,6 +268,9 @@
 
 - Added `lovr` package, a LUA-based game engine for VR and XR applications.
 
+- Updated `wsjtx` from 2.7.0 to 3.0.0 for amateur radio hobbyists who use FT8 and other related digital modes.
+  See the [release notes](https://wsjt.sourceforge.io/Release_Notes.txt) for the changelog.
+
 - `openrgb` was updated to 1.0rc2, which now uses Plugin API version 4.
   Some existing OpenRGB plugins may be incompatible or require updates.
 
