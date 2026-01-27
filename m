From: "Jeremy Derrac" <jeremy@derrac.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add jderrac
Date: Tue, 27 Jan 2026 10:52:48 +0000
Message-ID: <484341.patch.9562a66400a3@nixpkgs.nixlore.dev>
In-Reply-To: <484341@nixpkgs.nixlore.dev>
References: <484341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484341/commits/9562a66400a3e47feea3212ff421eec2bb646ca1
X-GitHub-Login: jderrac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a57e00aa135e..4e34c9462f36 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12443,6 +12443,13 @@
     githubId = 2377;
     name = "Jonathan del Strother";
   };
+  jderrac = {
+    email = "jeremy@derrac.fr";
+    github = "jderrac";
+    githubId = 1788613;
+    name = "Jérémy Derrac";
+    keys = [ { fingerprint = "7B18 DA58 169F AEB8 6826  D1D6 BED4 91C6 40AB 31DD"; } ];
+  };
   jdev082 = {
     email = "jdev0894@gmail.com";
     github = "jdev082";
