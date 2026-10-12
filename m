From: "Prophet" <206461177+UndefProphet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add undefprophet
Date: Mon, 12 Oct 2026 23:55:40 +0000
Message-ID: <573419.patch.677a914e398d@nixpkgs.nixlore.dev>
In-Reply-To: <573419@nixpkgs.nixlore.dev>
References: <573419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573419/commits/677a914e398db6bf55fc9d8b38fbc03e962ee041
X-GitHub-Login: UndefProphet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a28806386b44..6fd929c51944 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30515,6 +30515,11 @@
     githubId = 29992205;
     keys = [ { fingerprint = "6684 4E7D D213 C75D 8828  6215 C714 A58B 6C1E 0F52"; } ];
   };
+  undefprophet = {
+    name = "Prophet";
+    github = "undefprophet";
+    githubId = 206461177;
+  };
   ungeskriptet = {
     name = "David Wronek";
     email = "nix@david-w.eu";
