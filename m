From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-testing: 10.0-2026-07-21 -> 10.0-2026-08-14
Date: Mon, 27 Jul 2026 21:38:53 +0000
Message-ID: <546447.patch.b6d690b9341e@nixpkgs.nixlore.dev>
In-Reply-To: <546447@nixpkgs.nixlore.dev>
References: <546447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546447/commits/b6d690b9341edf39515f8c51983dacab68f9755f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index 5d4b9010e12c..e1e6dc569dc8 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,14 +25,14 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "10.0-2026-07-21";
+      version = "10.0-2026-08-14";
       src = {
-        rev = "667fa360548678b187c71689d415ef5afa613b59";
-        sha256 = "0fh1nf9xvz53hsg8kwxwmr31pj1khigdxf3k18p6x9hn1w9ai4x9";
+        rev = "29b1e0f34f2fefcaebe6f53103390e6a79f0646f";
+        sha256 = "12hnm0kwxf1m6z0xflh75swkfbwvykkasmv3a2n0bhqgl9snafbp";
       };
     };
     libVersion = {
-      version = "10.0-2026-07-21";
+      version = "10.0-2026-08-14";
       libSources = {
         symbols.rev = "94d8f4635e3ce67695aae0ee16d983d32346feaf";
         symbols.sha256 = "12w7qbqm9wk6b7d8ljdd46afskkqc2aanh8fyf36frwqy1mjfx87";
