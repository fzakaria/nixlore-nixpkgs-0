From: "Ansh-Sonkusare" <sonkusare.satish12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add anshsonkusare
Date: Tue, 12 May 2026 14:27:17 +0000
Message-ID: <519445.patch.b955fc779fa8@nixpkgs.nixlore.dev>
In-Reply-To: <519445@nixpkgs.nixlore.dev>
References: <519445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519445/commits/b955fc779fa8422d612342764e899156904355f9
X-GitHub-Login: Ansh-Sonkusare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8d804af54824..5f478687f410 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1941,6 +1941,12 @@
     matrix = "@schuelermine:matrix.org";
     keys = [ { fingerprint = "CDBF ECA8 36FE E340 1CEB  58FF BA34 EE1A BA3A 0955"; } ];
   }; # currently on hiatus, please do not ping until this notice is removed (or if it’s been like two years)
+  anshsonkusare = {
+    github = "Ansh-Sonkusare";
+    githubId = 59761933;
+    name = "Ansh Sonkusare";
+  };
+
   anstylian = {
     email = "agathangelos.stylianidis@gmail.com";
     github = "anstylian";
