From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus: 3.10.0 -> 3.11.1
Date: Thu, 09 Apr 2026 04:41:05 +0000
Message-ID: <508177.patch.e0a3e13a5fb7@nixpkgs.nixlore.dev>
In-Reply-To: <508177@nixpkgs.nixlore.dev>
References: <508177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508177/commits/e0a3e13a5fb72ab24c03439779263cee21f0532c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus/source.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus/source.nix b/pkgs/by-name/pr/prometheus/source.nix
index 88e1aa736d95..ae6a64249d77 100644
--- a/pkgs/by-name/pr/prometheus/source.nix
+++ b/pkgs/by-name/pr/prometheus/source.nix
@@ -1,6 +1,6 @@
 {
-  version = "3.10.0";
-  hash = "sha256-tTxHLngOsJ0STwfnBfuXN7CUaVgtpRGzEiFtXTWVDD4=";
-  npmDepsHash = "sha256-+nu7qfxlVa8OWARFgQnXj5riTQ0P1sjxbIgYUvJpcHw=";
-  vendorHash = "sha256-AsVy9RPemaKDuX8is2IXjlzRBsJFJiRfFj18SQl8Oc8=";
+  version = "3.11.1";
+  hash = "sha256-U3vvYRDzJprIQ03G7deRGc3NV0FPxTSH/RGKP1j5jxU=";
+  npmDepsHash = "sha256-4n4T2KN+QVhLso5rGk83UTdJ7zMseFpOq1anJc2dN1g=";
+  vendorHash = "sha256-wR1b5jV/2B50OeKokv8Ss+tpSXNjJBsLIZrK7gOb168=";
 }
