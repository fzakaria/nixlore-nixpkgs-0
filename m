From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] avalonia: update windowsdesktop dependency to match sdk
Date: Wed, 15 Oct 2025 11:47:30 +0000
Message-ID: <452225.patch.6daf1322262d@nixpkgs.nixlore.dev>
In-Reply-To: <452225@nixpkgs.nixlore.dev>
References: <452225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452225/commits/6daf1322262da72c073213cca70aae9e2a8ecdf1
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avalonia/deps.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/av/avalonia/deps.json b/pkgs/by-name/av/avalonia/deps.json
index a4594c6e3f8f..ac5c240205ec 100644
--- a/pkgs/by-name/av/avalonia/deps.json
+++ b/pkgs/by-name/av/avalonia/deps.json
@@ -887,8 +887,8 @@
   },
   {
     "pname": "Microsoft.WindowsDesktop.App.Ref",
-    "version": "8.0.20",
-    "hash": "sha256-EDrxjwHRVTirMADYU+po/ANd6LaoehL/9RSiuZEsIB0="
+    "version": "8.0.21",
+    "hash": "sha256-RufsU8Mr81jK6fIbULBgkv0BRVmobXL38L8rBwBjJyg="
   },
   {
     "pname": "Mono.Cecil",
