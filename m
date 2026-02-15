From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] cargo-nextest: add figsoda to maintainers
Date: Sun, 15 Feb 2026 16:53:50 +0000
Message-ID: <490745.patch.9d5df33f3633@nixpkgs.nixlore.dev>
In-Reply-To: <490745@nixpkgs.nixlore.dev>
References: <490745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490745/commits/9d5df33f36331c5673e74245f7e3bed67e787f8e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2272c8006fbc8a4f21ca5e89d43f8cd42f54997)
---
 pkgs/by-name/ca/cargo-nextest/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/cargo-nextest/package.nix b/pkgs/by-name/ca/cargo-nextest/package.nix
index a3c1faef50f5..30efc3f02484 100644
--- a/pkgs/by-name/ca/cargo-nextest/package.nix
+++ b/pkgs/by-name/ca/cargo-nextest/package.nix
@@ -48,6 +48,7 @@ rustPlatform.buildRustPackage rec {
       ekleog
       matthiasbeyer
       chrjabs
+      figsoda
     ];
   };
 }
