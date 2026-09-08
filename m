From: "Stefan Lendl" <git@stfl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add stfl
Date: Tue, 08 Sep 2026 20:39:03 +0000
Message-ID: <561410.patch.a42e33bf9dd3@nixpkgs.nixlore.dev>
In-Reply-To: <561410@nixpkgs.nixlore.dev>
References: <561410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561410/commits/a42e33bf9dd37c7de3f77c92c2e3f275c5801970
X-GitHub-Login: stfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5, claude-opus-5)
Claude-Session: https://claude.ai/code/session_017W5bkRwNxp1HjUMW9dSJaN
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7129de5282b9..0acce5c6887d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28587,6 +28587,12 @@
     name = "Steve Streza";
     keys = [ { fingerprint = "DFED 4E42 34E7 348C 57D4  6568 C4DC 30F8 5ABC 6FA1"; } ];
   };
+  stfl = {
+    email = "nixpkgs@stfl.dev";
+    github = "stfl";
+    githubId = 1321542;
+    name = "Stefan Lendl";
+  };
   stianlagstad = {
     email = "stianlagstad@gmail.com";
     github = "stianlagstad";
