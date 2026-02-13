From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] abseil-cpp: 20250814.2 -> 20260107.1
Date: Fri, 13 Feb 2026 23:27:05 +0000
Message-ID: <490258.patch.6796a6522369@nixpkgs.nixlore.dev>
In-Reply-To: <490258@nixpkgs.nixlore.dev>
References: <490258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490258/commits/6796a6522369e6369129799897aa3c1bc915bd79
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abseil-cpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ab/abseil-cpp/package.nix b/pkgs/by-name/ab/abseil-cpp/package.nix
index 8e26cb30a690..37806c0e7ce1 100644
--- a/pkgs/by-name/ab/abseil-cpp/package.nix
+++ b/pkgs/by-name/ab/abseil-cpp/package.nix
@@ -5,4 +5,4 @@
 # library.”  Therefore, we keep packages `abseil-cpp_YYYYMM` for each
 # required LTS branch, leaving `abseil-cpp` as an alias.
 
-{ abseil-cpp_202508 }: abseil-cpp_202508
+{ abseil-cpp_202601 }: abseil-cpp_202601
