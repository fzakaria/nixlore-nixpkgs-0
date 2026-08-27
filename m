From: "Alex E" <alex@reclaimprotocol.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add scratch-net
Date: Thu, 27 Aug 2026 21:12:17 +0000
Message-ID: <557166.patch.cb344109030f@nixpkgs.nixlore.dev>
In-Reply-To: <557166@nixpkgs.nixlore.dev>
References: <557166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557166/commits/cb344109030faaa1bef74472766eb50e7da03cba
X-GitHub-Login: Scratch-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ba3ae502d07c..eefe0f2a92bf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25832,6 +25832,12 @@
     githubId = 12714892;
     name = "Thomas Jasny";
   };
+  scratch-net = {
+    email = "telego.support@proton.me";
+    github = "Scratch-net";
+    githubId = 7219414;
+    name = "Alex";
+  };
   screendriver = {
     email = "nix@echooff.de";
     github = "screendriver";
