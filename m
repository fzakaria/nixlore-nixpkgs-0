From: "elvan.bilsel" <elvan.bilsel@turksat.com.tr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add erelbi
Date: Thu, 22 Oct 2026 17:52:57 +0000
Message-ID: <577475.patch.70825c269bad@nixpkgs.nixlore.dev>
In-Reply-To: <577475@nixpkgs.nixlore.dev>
References: <577475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577475/commits/70825c269badda2500233643e203bbbe1d1e5420
X-GitHub-Login: erelbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1f9d1a43848a..edc1ca0cd980 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8758,6 +8758,11 @@
     name = "Alexandre Iooss";
     keys = [ { fingerprint = "2D37 1AD2 7E2B BC77 97E1  B759 6C79 278F 3FCD CC02"; } ];
   };
+  erelbi = {
+    github = "erelbi";
+    githubId = 30519822;
+    name = "Ergün Elvan Bilsel";
+  };
   ereslibre = {
     email = "ereslibre@ereslibre.es";
     matrix = "@ereslibre:matrix.org";
