From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime_48: 48.0.10 -> 48.0.11
Date: Thu, 10 Dec 2026 22:49:09 +0000
Message-ID: <600537.patch.ea78ddfc792a@nixpkgs.nixlore.dev>
In-Reply-To: <600537@nixpkgs.nixlore.dev>
References: <600537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600537/commits/ea78ddfc792aa695d3c0724b20f127fd7aa35b38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 17110da25034..53d225ae6f25 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -24,9 +24,9 @@ let
       cargoHash = "sha256-+sDjlI1XHWrXZw50B11Y4A2bJwFCgFMgnCh26i5Jpfg=";
     };
     lts-48 = {
-      version = "48.0.10";
-      hash = "sha256-Pub0pqEMxmIxED/QEyz8mvyqTR7e0r40TnkZLETn8X0=";
-      cargoHash = "sha256-wLU/Y2rrOGW3pucBlhgShc1/pkN1Pm9L1u7x2alFUNE=";
+      version = "48.0.11";
+      hash = "sha256-/55CUeYaesyWvr1A7s0d55slPl7H4y3ewhLT8YrynoA=";
+      cargoHash = "sha256-DPQdlPLKQjgc508viGxRdFGrdxeERlzwQs42OVBkpjU=";
     };
     main = {
       version = "51.0.1";
