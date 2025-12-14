From: "Prophet" <206461177+UndefinedProphet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add Prophet
Date: Sun, 14 Dec 2025 23:46:23 +0000
Message-ID: <470876.patch.160228df0a08@nixpkgs.nixlore.dev>
In-Reply-To: <470876@nixpkgs.nixlore.dev>
References: <470876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470876/commits/160228df0a0892249df6c4816ed73d95f7c10f44
X-GitHub-Login: UndefProphet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9f0e212cddfb..8e855732fbf8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27152,6 +27152,11 @@
     githubId = 29992205;
     keys = [ { fingerprint = "6684 4E7D D213 C75D 8828  6215 C714 A58B 6C1E 0F52"; } ];
   };
+  undefinedprophet = {
+    name = "Prophet";
+    github = "undefinedprophet";
+    githubId = 206461177;
+  };
   ungeskriptet = {
     name = "David Wronek";
     email = "nix@david-w.eu";
