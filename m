From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 25.12.1.649-stable -> 25.12.2.54-stable
Date: Fri, 09 Jan 2026 07:58:41 +0000
Message-ID: <478321.patch.11269bf95fc0@nixpkgs.nixlore.dev>
In-Reply-To: <478321@nixpkgs.nixlore.dev>
References: <478321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478321/commits/11269bf95fc0bf3e1ed122efd1226c74db77ed8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index 247d6cb44a31..5e82a1161402 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "25.12.1.649-stable";
-  rev = "bf4280aa19d3bade619578a749919e25ce490861";
-  hash = "sha256-0lxB/MXLUmO7Bzqj23EfPPBb3IePr/fmjPwg8EzaTVQ=";
+  version = "25.12.2.54-stable";
+  rev = "e06d8a2be22920e4c146389bbde5358b78aa8ef6";
+  hash = "sha256-F9v+qwjnqsp9At5h41gNWP8cD6C7nnI0AjuOU2mRfPs=";
   lts = false;
 }
