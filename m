From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang-language-platform: 2026-10-14 -> 2026-11-30
Date: Fri, 27 Nov 2026 12:12:33 +0000
Message-ID: <594076.patch.bb1a92c3a581@nixpkgs.nixlore.dev>
In-Reply-To: <594076@nixpkgs.nixlore.dev>
References: <594076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594076/commits/bb1a92c3a58104477697fd662aaf31958a7ba2e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../er/erlang-language-platform/hashes.json   | 29 +++++++++----------
 .../er/erlang-language-platform/package.nix   |  2 +-
 2 files changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/er/erlang-language-platform/hashes.json b/pkgs/by-name/er/erlang-language-platform/hashes.json
index 50d557556d70..55e05a999047 100644
--- a/pkgs/by-name/er/erlang-language-platform/hashes.json
+++ b/pkgs/by-name/er/erlang-language-platform/hashes.json
@@ -1,17 +1,16 @@
 {
-  "elp-linux-aarch64-unknown-linux-gnu-otp-27.3": "sha256-KC9fJhBca8ZOF3RaOLpXGDAMUQctNK+7KgMWPbxKvHE=",
-  "elp-linux-aarch64-unknown-linux-gnu-otp-28.5": "sha256-LDCgSnRq4pQA8mBF6+0lJ3zwkVEkiObfpXJ+rHDWvrk=",
-  "elp-linux-aarch64-unknown-linux-gnu-otp-29.1": "sha256-wVt3YCItn+1Be5lnkM0UqvlJ++PvETJAvdwvp+c67CE=",
-  "elp-linux-x86_64-unknown-linux-gnu-otp-27.3": "sha256-eXMVYns3zaiCyPnBzWwSB3AKzK5QTiZR473fpK9NenM=",
-  "elp-linux-x86_64-unknown-linux-gnu-otp-28.5": "sha256-6TxLEKRGwzDB24WlPxAb/r6I0ZNzsSE1ZMkUlT3fXsA=",
-  "elp-linux-x86_64-unknown-linux-gnu-otp-29.1": "sha256-MlHy01UK3yjzNSloYQP6ux+/Cw5961zQa5PasGuGR+o=",
-  "elp-macos-aarch64-apple-darwin-otp-27.3": "sha256-sW/K43u64t7yFjpHee8J/r2ZBOwzgmmKADLhGMdwp9w=",
-  "elp-macos-aarch64-apple-darwin-otp-28.5": "sha256-58TAqYdvnhfIBkU2J9ifE7JdIrQ+BIERemk00qKDd9c=",
-  "elp-macos-aarch64-apple-darwin-otp-29.1": "sha256-MxHtxrTB1u18tqik4349jRn/6HnQBhYtM3U9LHL9zdQ=",
-  "elp-macos-x86_64-apple-darwin-otp-27.3": "sha256-AMr93bXImO0bBFEB9zE0tS/xU68V7uQsuomspty5fEI=",
-  "elp-macos-x86_64-apple-darwin-otp-28.5": "sha256-J/Xz6mq3IT8OPZqTJF3FmlAdksyF7bEajkIfC9zwXiQ=",
-  "elp-macos-x86_64-apple-darwin-otp-29.1": "sha256-LrSyp6F/+W9x/0Vhddt8DMJloc7h5hbdv7DAJ3G1HtA=",
-  "elp-windows-x86_64-pc-windows-msvc-otp-27.3": "sha256-5pIQoIRwgvzDFN9UqEA9sgZHD5a8WlrvgB6/Ji7dDP8=",
-  "elp-windows-x86_64-pc-windows-msvc-otp-28.5": "sha256-HfdAiWbr2WiQpcPAT16rZVMqcgQrfMdojirx9k3xm2M=",
-  "elp-windows-x86_64-pc-windows-msvc-otp-29.1": "sha256-o/VXnDnzfDU84ljsANxc3qBVDFauZXkgbt/NeGOGRuM="
+  "elp-linux-aarch64-unknown-linux-gnu-otp-27.3": "sha256-2yUVZ/gdhbU/zWgROFBAzwceoWk92a0PT4Y3Dk3V0B8=",
+  "elp-linux-aarch64-unknown-linux-gnu-otp-28.5": "sha256-99vzM9rMwBH4g4PKZXhFbeiSsgViIrMQwQPD5hfljyY=",
+  "elp-linux-aarch64-unknown-linux-gnu-otp-29.1": "sha256-NiOydf/sxOjEobF+Yal4mkXTiH0UqrMRfEW6V4pyn6o=",
+  "elp-linux-x86_64-unknown-linux-gnu-otp-27.3": "sha256-ELnVI+SQM/esjkxKZsnRBDZ5F1VEkAt1qZV93YMk08Y=",
+  "elp-linux-x86_64-unknown-linux-gnu-otp-28.5": "sha256-XIzW9VurEWO5ZCr8jNTUbKtmO6yuHprXASk2M//MIfM=",
+  "elp-linux-x86_64-unknown-linux-gnu-otp-29.1": "sha256-86zxqZktCGr2ul0HcTuW148zhaMCnZ/7/Jjcofw1T4M=",
+  "elp-macos-aarch64-apple-darwin-otp-27.3": "sha256-sR0162f7/eHp7o6Z7UA7J66yFVFxQrX69H/PiFEeix0=",
+  "elp-macos-aarch64-apple-darwin-otp-28.5": "sha256-fleT36vLRqneUanIUw2a160ob5u02mwzt1skGmuCJ5E=",
+  "elp-macos-aarch64-apple-darwin-otp-29.1": "sha256-cmjmsnAya71i0hmtfA5RP8zsSF5OigMjFmFaPdd5zdQ=",
+  "elp-macos-x86_64-apple-darwin-otp-27.3": "sha256-M1A+lR1IjrONO9eo5IjnJyvmwbmjTr3pqtQQI4/nOXE=",
+  "elp-macos-x86_64-apple-darwin-otp-29.1": "sha256-ca8yyMJ7RRtUpgWQgW+u73LDFA69x0FcEKtDykW07qw=",
+  "elp-windows-x86_64-pc-windows-msvc-otp-27.3": "sha256-8bPLrxMEbK3xIkNBM9YPVyi20TLg0rbJb2izlq0sHwk=",
+  "elp-windows-x86_64-pc-windows-msvc-otp-28.5": "sha256-mZQmRfV5wzP5KBeBkiUiBhx3+GtarXrFiLyvT4cM53s=",
+  "elp-windows-x86_64-pc-windows-msvc-otp-29.1": "sha256-rgaHBJbwdxNH1Jat0WdEqANlO6QjY9yW7WeYRlw3EfQ="
 }
diff --git a/pkgs/by-name/er/erlang-language-platform/package.nix b/pkgs/by-name/er/erlang-language-platform/package.nix
index 1359a923efef..6ca60fb30b08 100644
--- a/pkgs/by-name/er/erlang-language-platform/package.nix
+++ b/pkgs/by-name/er/erlang-language-platform/package.nix
@@ -33,7 +33,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "erlang-language-platform";
-  version = "2026-10-14";
+  version = "2026-11-30";
 
   src = fetchurl {
     url = "https://github.com/WhatsApp/erlang-language-platform/releases/download/${version}/${release_name}.tar.gz";
