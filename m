From: "Pierre Allix" <pierre.allix.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang-language-platform: 2026-01-15 -> 2026-08-10
Date: Wed, 30 Sep 2026 13:09:47 +0000
Message-ID: <568661.patch.cb70ea04545a@nixpkgs.nixlore.dev>
In-Reply-To: <568661@nixpkgs.nixlore.dev>
References: <568661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568661/commits/cb70ea04545a1f0d04621d850168ccc42e060f7e
X-GitHub-Login: pallix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../er/erlang-language-platform/hashes.json   | 30 +++++++++----------
 .../er/erlang-language-platform/package.nix   |  2 +-
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/er/erlang-language-platform/hashes.json b/pkgs/by-name/er/erlang-language-platform/hashes.json
index bd3bd24a8d1a..f135609256e7 100644
--- a/pkgs/by-name/er/erlang-language-platform/hashes.json
+++ b/pkgs/by-name/er/erlang-language-platform/hashes.json
@@ -1,17 +1,17 @@
 {
-  "elp-linux-aarch64-unknown-linux-gnu-otp-26.2": "sha256-t9Ka7V1M7BYjoqgmhD3x5b6b39Dq35RjkgWwZkT1D2Y=",
-  "elp-linux-aarch64-unknown-linux-gnu-otp-27.3": "sha256-65BdH9LJSzRQQqFQvAKbDMJvQtpuM+QDN3HbpPC6Zws=",
-  "elp-linux-aarch64-unknown-linux-gnu-otp-28": "sha256-RJmkxEJJenWR7hyL5hTX53CmWi8FE3DGnGT/uWrYEkU=",
-  "elp-linux-x86_64-unknown-linux-gnu-otp-26.2": "sha256-CFFOhI1aYs+gc/vMUml+/1sPT4O4rOHynL/yIq4aTN8=",
-  "elp-linux-x86_64-unknown-linux-gnu-otp-27.3": "sha256-c4DXTD0VxIdGFsxp4PKgq6PZlv9CUi2DteZ77Qs9lV0=",
-  "elp-linux-x86_64-unknown-linux-gnu-otp-28": "sha256-72kcw8OqSdkl2vL33qd3Fpk2UsRVl6mF5MgWMlnjjCU=",
-  "elp-macos-aarch64-apple-darwin-otp-26.2": "sha256-DsB7Y5yJ9dcD9kIrdwwFRxkQ/0hUxJ7cgpYKJLi8k5Q=",
-  "elp-macos-aarch64-apple-darwin-otp-27.3": "sha256-brx8NyWhloBo88RGAxqYWgbEEkcMOKgCglgX9xyTBNs=",
-  "elp-macos-aarch64-apple-darwin-otp-28": "sha256-rHbXbB0tmPz4BEjJ9AAvns4qvkpH2d3j7qFR7H6rlvc=",
-  "elp-macos-x86_64-apple-darwin-otp-26.2": "sha256-wfhlLbWIc9Rgv8cgipuiaL36BSmGE3SSBm8I7jvZHrk=",
-  "elp-macos-x86_64-apple-darwin-otp-27.3": "sha256-pgNKP2Eh5f9pREYzLsXZZNZvPYtnx/6vJsibCWsibDA=",
-  "elp-macos-x86_64-apple-darwin-otp-28": "sha256-crMKoxhhcOxquiyu5TBd6dF1tsdN7VqHd3hHAT1/iac=",
-  "elp-windows-x86_64-pc-windows-msvc-otp-26.2": "sha256-4U9XGA3b6aI8f2sHMGec87KghnAyY8auqKq4U3joEKY=",
-  "elp-windows-x86_64-pc-windows-msvc-otp-27.3": "sha256-HrgOkCM54va380X7w+5FMszXC3mb8F6kZa73zNspX+0=",
-  "elp-windows-x86_64-pc-windows-msvc-otp-28": "sha256-egwPYf8MfGWLj+Ruk/tPQmWKRaOFMUNLtNJkSJl3RPw="
+  "elp-linux-aarch64-unknown-linux-gnu-otp-27.3": "sha256-Cvcb1i6VmYt+V+3SCDFBtg7atR0KLamI5ucau4jNPzQ=",
+  "elp-linux-aarch64-unknown-linux-gnu-otp-28.5": "sha256-7t5xHHSqk9af06G2X7iPEBafy/+40vyDBIYDPYL1zO8=",
+  "elp-linux-aarch64-unknown-linux-gnu-otp-29": "sha256-kcmCh/VzhmB2blcuzcHf+bBtBB6tG0Y/BCLcW/xkmfw=",
+  "elp-linux-x86_64-unknown-linux-gnu-otp-27.3": "sha256-wOZyqDgbXqeH6UqHKEdWexDZtNAFPKEUj0sjb2GvPGM=",
+  "elp-linux-x86_64-unknown-linux-gnu-otp-28.5": "sha256-dzK/P1Ky/Ai29FQo+4oU7noT04rkWC5vtP7JF2zm4PA=",
+  "elp-linux-x86_64-unknown-linux-gnu-otp-29": "sha256-cR6oWbnJmOuZD55kfgMCnDqh37YbF35t5b+VxptiaVs=",
+  "elp-macos-aarch64-apple-darwin-otp-27.3": "sha256-cxepk07cQR6UOS1cxyDy4MGBEueVkGBniq701trN2fI=",
+  "elp-macos-aarch64-apple-darwin-otp-28.5": "sha256-KWAgiiSyuX5zbhVxs1Dbk68AEPkW0Tb5I5BKFXzAfFU=",
+  "elp-macos-aarch64-apple-darwin-otp-29": "sha256-vUSQZh30uF9lVByc4EIUI5ZzAEBIa981y13xsrrCJ2E=",
+  "elp-macos-x86_64-apple-darwin-otp-27.3": "sha256-18c5prI7p7/A/ISBYZ7FXkElfQjLeqixZJn7TE9eOOI=",
+  "elp-macos-x86_64-apple-darwin-otp-28.5": "sha256-NAKEm7HINV3/GM5R6Bzd1n7g/JDUSbnhpMjT0as41c4=",
+  "elp-macos-x86_64-apple-darwin-otp-29": "sha256-JFElTISq7vsN2Sg4f9WSflN3Z8JRwoK+8z1Ped1NJzs=",
+  "elp-windows-x86_64-pc-windows-msvc-otp-27.3": "sha256-bE7Zq3bJy7L2rns6jcBhIaSsbtqU0Tv3pjjTyxEbf04=",
+  "elp-windows-x86_64-pc-windows-msvc-otp-28.5": "sha256-q+FOz7aMR4sYZ0GHZRI5U0lzwjTfrTYoM6UZPCXpwho=",
+  "elp-windows-x86_64-pc-windows-msvc-otp-29": "sha256-DyZqYHURmrVcaZBWQTyowWLJA96m3tTuHFA0h1BXwew="
 }
diff --git a/pkgs/by-name/er/erlang-language-platform/package.nix b/pkgs/by-name/er/erlang-language-platform/package.nix
index 89109ff74a3d..96329bdcde1a 100644
--- a/pkgs/by-name/er/erlang-language-platform/package.nix
+++ b/pkgs/by-name/er/erlang-language-platform/package.nix
@@ -33,7 +33,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "erlang-language-platform";
-  version = "2026-01-15";
+  version = "2026-08-10";
 
   src = fetchurl {
     url = "https://github.com/WhatsApp/erlang-language-platform/releases/download/${version}/${release_name}.tar.gz";
