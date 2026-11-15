From: "cubewhy" <qby140326@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osu-lazer: 2026.1005.0 -> 2026.1115.0
Date: Sun, 15 Nov 2026 20:15:22 +0000
Message-ID: <588728.patch.2f1775f0b67f@nixpkgs.nixlore.dev>
In-Reply-To: <588728@nixpkgs.nixlore.dev>
References: <588728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588728/commits/2f1775f0b67f9829b9c9c06df460bc67a2e71e13
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 95ac04b8edf1669171701626ce714eb0d970cae5)
---
 pkgs/by-name/os/osu-lazer/deps.json   | 108 +++++++++++++-------------
 pkgs/by-name/os/osu-lazer/package.nix |   4 +-
 2 files changed, 56 insertions(+), 56 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer/deps.json b/pkgs/by-name/os/osu-lazer/deps.json
index ef352fd3a1ee..bc60e67c3dab 100644
--- a/pkgs/by-name/os/osu-lazer/deps.json
+++ b/pkgs/by-name/os/osu-lazer/deps.json
@@ -326,68 +326,68 @@
   },
   {
     "pname": "MessagePack",
-    "version": "2.5.302",
-    "hash": "sha256-Dx/ofFClAvm+7NhI4k1OjNMIYAksRJcnFtmP0wPrgZ0="
+    "version": "2.5.303",
+    "hash": "sha256-GayjEcVaaipB9aFOx+GDT9IHui0bIs9/dhHThkU+Cc0="
   },
   {
     "pname": "MessagePack",
-    "version": "3.1.8",
-    "hash": "sha256-SD0IcA49uwpKBCV2qDJcuWlh/b0OKIkeRVXgnEwhV7g="
+    "version": "3.1.12",
+    "hash": "sha256-viExYMpYozjsk2GGVqPZvlaSscXDn4PFOQZoIt5OPyA="
   },
   {
     "pname": "MessagePack.Annotations",
-    "version": "3.1.8",
-    "hash": "sha256-Z2dbN0UNiYroJwvpdT1C7HqMiVbFeMkYkTaF7q1+szM="
+    "version": "3.1.12",
+    "hash": "sha256-yBeXR/jFHpAoGNAeETMwLg/iu+KdqB5ExH3URgvqfI0="
   },
   {
     "pname": "MessagePackAnalyzer",
-    "version": "3.1.8",
-    "hash": "sha256-iKUIxHaBzepfVgL2453xQNxyMIoBxvIXu6RhaKiO5Wg="
+    "version": "3.1.12",
+    "hash": "sha256-hIx5XeWTm3n8n4uoVzYTyBuPmeqB1S0wiCW63WiRxiw="
   },
   {
     "pname": "Microsoft.AspNetCore.Connections.Abstractions",
-    "version": "10.0.12",
-    "hash": "sha256-iK3zZEk/f1PA/e8opG/DkwTY723IV8oVZCjWd7eNlkw="
+    "version": "10.0.13",
+    "hash": "sha256-vKTgFWsav/5jScnDTB+J8YCYQXECA1pFoYvPaeP5NGI="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Connections.Client",
-    "version": "10.0.12",
-    "hash": "sha256-oooNTGEw0esL9rhGJbFxERJ5IyQxh/tlpawmjbLZIUQ="
+    "version": "10.0.13",
+    "hash": "sha256-Qcp0r0rqHlxeUDc8Weafyr8LJNG5i6RI4ShaTJIrxqY="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Connections.Common",
-    "version": "10.0.12",
-    "hash": "sha256-VNFNWEf+MF0p0GLPens8QgSRjBM7HQmpn1TwepVlehI="
+    "version": "10.0.13",
+    "hash": "sha256-qaVCnuSzm+1mQvkcQfchKkC4SQuZBcxMMmBaU9Zx518="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Client",
-    "version": "10.0.12",
-    "hash": "sha256-Z5JPamufDGQoelwXzKOhd1lmUBwsmbPnMgVRGKIALgM="
+    "version": "10.0.13",
+    "hash": "sha256-z6cvyvDfYCne4/LHadurxIpU8DNsg7blsTHOudFfaf8="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Client.Core",
-    "version": "10.0.12",
-    "hash": "sha256-kIE8lvxY8O+Cn2fPrfrJ1/izXiy9Nlw/DaF59Z4PaAo="
+    "version": "10.0.13",
+    "hash": "sha256-pMRFe+sH5P6Y7TR23OzPgD/Dmk4vXh2oJ99r+7M8AM4="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Common",
-    "version": "10.0.12",
-    "hash": "sha256-mzZT4nr+aMaLi0XUgvSyhG+bBKYAoUt/SVxS+wkb5Sk="
+    "version": "10.0.13",
+    "hash": "sha256-X2Fh6+C3cdxMdw4f8G1LzBNSpFRbwGHg2wJIjIbwP+g="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Protocols.Json",
-    "version": "10.0.12",
-    "hash": "sha256-0kdm/5LW6Bn6tcCZHuq7Xbf+eBKHu8KQky7Vxq6ufgI="
+    "version": "10.0.13",
+    "hash": "sha256-I6n1/s/xmiKzBDwgwA1j81z9/UJnsWKkCV84lZ/avlg="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Protocols.MessagePack",
-    "version": "10.0.12",
-    "hash": "sha256-7mOfLCYU5FvjSBvu+J+Cv42C39JZ1FGKS2GoDcHhCiA="
+    "version": "10.0.13",
+    "hash": "sha256-5kvQPLF0Xj29UNLHvPhWAm/0+283+XYN0lw6+cm/VZs="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Protocols.NewtonsoftJson",
-    "version": "10.0.12",
-    "hash": "sha256-RZ0ERD60bcyLkEOyEPWt2A8Z83m06GJNwFeVmCtAWDM="
+    "version": "10.0.13",
+    "hash": "sha256-QkKJI03K2aGfiF7Fb65K95CSXpy52iABriGZfU6kXdk="
   },
   {
     "pname": "Microsoft.CodeAnalysis.BannedApiAnalyzers",
@@ -396,8 +396,8 @@
   },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
-    "version": "10.0.12",
-    "hash": "sha256-Xo7TUwBtrfVdXH9W0jcyHCC7EMeGJi5rJVJnVuEDYzI="
+    "version": "10.0.13",
+    "hash": "sha256-Zh5mlrNeiKXNzrGsIj2vowOlryfH34vuIhVsDdxe4Nc="
   },
   {
     "pname": "Microsoft.Diagnostics.NETCore.Client",
@@ -411,8 +411,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.12",
-    "hash": "sha256-9zl98oXLKjTIimkpcQwLjthJEzguKucI9zQGC8CRzlE="
+    "version": "10.0.13",
+    "hash": "sha256-MyfkDhCLTWVQ1rTkc3BGZ4+6ZTDcSCEt2O9zxSxe5L8="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -421,13 +421,13 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.12",
-    "hash": "sha256-uXnGMBkfbEi1SMrYZtgiSg7Q5ue+CrqH9FS1dZe2N3k="
+    "version": "10.0.13",
+    "hash": "sha256-iQsWb83BNHtt652J0ljhJvn4X0/QV9A4zzYf9gSmwzg="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.12",
-    "hash": "sha256-RmT6sKxLVriTUzP1nunngByKuW3nxXyztuuBkqWmHFU="
+    "version": "10.0.13",
+    "hash": "sha256-Z2+btHojrzSfhbb0X3HXpjTbYKcbXJ83DQNyFajzrIw="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
@@ -436,18 +436,18 @@
   },
   {
     "pname": "Microsoft.Extensions.Features",
-    "version": "10.0.12",
-    "hash": "sha256-7m5RaSvqfro7BgMffAorjkYrFQffA8ZqOqH0bWHdnMA="
+    "version": "10.0.13",
+    "hash": "sha256-k2N24isy6Ypoqa4TZXfM0r+8TzcsCQvZN7pyfv+cl84="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.12",
-    "hash": "sha256-U5kZ3JCVbSc6xn0k6Zrn2SqJOEi279NowdDmHlvJVak="
+    "version": "10.0.13",
+    "hash": "sha256-q8IVivjMCdtveXC/p+NIoAHLIGktkH2sYtcseF0rz10="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.12",
-    "hash": "sha256-NOqqYK+2HtPYbi4maergxpDQ4jfopwZrpb20WjhnCec="
+    "version": "10.0.13",
+    "hash": "sha256-jAn0MoqAFxa4mXcH+1ZwE9sZOTW0755piXyD3JxWyLE="
   },
   {
     "pname": "Microsoft.Extensions.ObjectPool",
@@ -456,8 +456,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.12",
-    "hash": "sha256-7skJFvEdhOpB6UK1nL+C8eMnJth+mb5+4rJCTjFXD/c="
+    "version": "10.0.13",
+    "hash": "sha256-2IXVR6Nzd0E94EBm+/mE3kA1m4dwGPJMOukMCyLgPs4="
   },
   {
     "pname": "Microsoft.Extensions.Options",
@@ -466,8 +466,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.12",
-    "hash": "sha256-l+50Kv4MsGNFWCYvklzBErWILQnbjRaVdeVZAx2mOSI="
+    "version": "10.0.13",
+    "hash": "sha256-el8dy8xue5TLPnwY0irO9YI5Sf6UtAdq0g/wVzIsbm8="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -581,13 +581,13 @@
   },
   {
     "pname": "ppy.osu.Framework",
-    "version": "2026.1005.0",
-    "hash": "sha256-bvkW4xTMjkJ9OmzIQ3Nv8BU4OjiURBYp2LfNNHT//fo="
+    "version": "2026.1114.0",
+    "hash": "sha256-9nenN7IEbGakG5pqCfAIoADb1HOEg1nXCtE8HukLIcI="
   },
   {
     "pname": "ppy.osu.Framework.NativeLibs",
-    "version": "2025.806.0-nativelibs",
-    "hash": "sha256-2oqo+sJvTnV3bTCLOlReOWTJpg0eI+g62Q+e2iXImeU="
+    "version": "2026.1113.0-nativelibs",
+    "hash": "sha256-WfkPOn8IKDI8DQ+Rg5lsleyMGfRq2gTgP1WkkG5WCyE="
   },
   {
     "pname": "ppy.osu.Framework.SourceGeneration",
@@ -596,8 +596,8 @@
   },
   {
     "pname": "ppy.osu.Game.Resources",
-    "version": "2026.918.0",
-    "hash": "sha256-Vo5NNZDR41PL9Uzhu2XfLXn+5bWLmF8x11jsP6Lzv8k="
+    "version": "2026.1112.1",
+    "hash": "sha256-ZCHjUdS+tW+c+1cB4OtYxWGUfcQea2ziUkasXqhLxno="
   },
   {
     "pname": "ppy.osuTK.NS20",
@@ -696,8 +696,8 @@
   },
   {
     "pname": "SQLitePCLRaw.core",
-    "version": "2.1.12",
-    "hash": "sha256-rwaQQTj/ptyVpZkTPWTSVHFtb6zHVDprO5EHk9rp3KU="
+    "version": "2.1.13",
+    "hash": "sha256-2T1ferP4ZMR3IqLZAEjDGhqsdD4VPYe59KB1ie4vna8="
   },
   {
     "pname": "SQLitePCLRaw.core",
@@ -711,8 +711,8 @@
   },
   {
     "pname": "StbiSharp",
-    "version": "1.2.2",
-    "hash": "sha256-e1++W349CQseZFdW17WKfmgJH2t2JVFQgeP71RQe/Y8="
+    "version": "1.2.3",
+    "hash": "sha256-a86/M3EWeqnsxTQ/K5lY7643ltVFP9fvjAjfM4+zLtA="
   },
   {
     "pname": "System.ComponentModel.Annotations",
diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index cee0f611c7fc..527aa9efd49c 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -23,13 +23,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "osu-lazer";
-  version = "2026.1005.0";
+  version = "2026.1115.0";
 
   src = fetchFromGitHub {
     owner = "ppy";
     repo = "osu";
     tag = "${finalAttrs.version}-lazer";
-    hash = "sha256-CjD7urrR0+9p0UWxl28AsmbSZVLTCMHvyrTohRzpvPU=";
+    hash = "sha256-1sjKtCkcXc1LOT/E1/cCbTiyl3hn+tO4U0sNHawVAuo=";
   };
 
   projectFile = "osu.Desktop/osu.Desktop.csproj";
