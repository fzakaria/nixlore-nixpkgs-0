From: "Rory&" <root@rory.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.{clion,datagrip,goland,jetbrains-{gateway,mps},rider,ruby-mine,rust-rover,webstorm}: -> latest
Date: Wed, 18 Nov 2026 04:21:32 +0000
Message-ID: <589747.patch.a15881500932@nixpkgs.nixlore.dev>
In-Reply-To: <589747@nixpkgs.nixlore.dev>
References: <589747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589747/commits/a1588150093268c2bc6ec4bc1a3a53676b76ea5f
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clion/version.json             | 16 ++++++++--------
 pkgs/by-name/da/datagrip/version.json          | 16 ++++++++--------
 pkgs/by-name/go/goland/version.json            | 16 ++++++++--------
 pkgs/by-name/je/jetbrains-gateway/version.json | 16 ++++++++--------
 pkgs/by-name/je/jetbrains-mps/version.json     | 16 ++++++++--------
 pkgs/by-name/ri/rider/version.json             | 16 ++++++++--------
 pkgs/by-name/ru/ruby-mine/version.json         | 16 ++++++++--------
 pkgs/by-name/ru/rust-rover/version.json        | 16 ++++++++--------
 pkgs/by-name/we/webstorm/version.json          | 16 ++++++++--------
 9 files changed, 72 insertions(+), 72 deletions(-)

diff --git a/pkgs/by-name/cl/clion/version.json b/pkgs/by-name/cl/clion/version.json
index 6d170fa98cd0..c7f5dbac52de 100644
--- a/pkgs/by-name/cl/clion/version.json
+++ b/pkgs/by-name/cl/clion/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.2.4.1",
-  "buildNumber": "262.11879.106",
+  "version": "2026.3.0.1",
+  "buildNumber": "263.7307.257",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/cpp/CLion-2026.2.4.1.tar.gz",
-      "hash": "sha256-bdJNAPgwhSZWUx0LXktL3rXcEWX6DfyGjds+srfVSro="
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.3.0.1.tar.gz",
+      "hash": "sha256-cmEKWLlSbdg6tmuIWyFusguHobrDoLwFcfCr0HKiDY4="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/cpp/CLion-2026.2.4.1-aarch64.tar.gz",
-      "hash": "sha256-5pGfzKiLdBKbQgJAYKXQfloZBjNJbpPo9xJ/+sr+uwI="
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.3.0.1-aarch64.tar.gz",
+      "hash": "sha256-Zyrk9uobrp6ZngkM3uo3vM8kkrzQrXDhyPjBFJqdQRE="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/cpp/CLion-2026.2.4.1-aarch64.dmg",
-      "hash": "sha256-0zLkUy+xL3SAGgVwfHhPV88P9ziVEWgR+m6+Wi9WghY="
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.3.0.1-aarch64.dmg",
+      "hash": "sha256-jOR18nE85zAtxdpYOqekF0kmBaFJKLBvmTmxKKktNBU="
     }
   }
 }
diff --git a/pkgs/by-name/da/datagrip/version.json b/pkgs/by-name/da/datagrip/version.json
index ba67f42366dd..0e58d722f0e7 100644
--- a/pkgs/by-name/da/datagrip/version.json
+++ b/pkgs/by-name/da/datagrip/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.2.6.1",
-  "buildNumber": "262.11879.103",
+  "version": "2026.3",
+  "buildNumber": "263.7307.216",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.2.6.1.tar.gz",
-      "hash": "sha256-ASewtG6ai9L2UTCzlosM0E/zDYOfkfKzgJ5kk025ieo="
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3.tar.gz",
+      "hash": "sha256-79waVodYq0u7oss9H1K2OEmhDn3dLBNu2cJv0y+4BlA="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.2.6.1-aarch64.tar.gz",
-      "hash": "sha256-9ZPBU2AtHZZDo291lH8K0N5W8vqEN9W93RnszeLBRo8="
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3-aarch64.tar.gz",
+      "hash": "sha256-rVYrDdJlPxv6uRBMSVvAupESSWxe9PUnDMXyXntGBnM="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.2.6.1-aarch64.dmg",
-      "hash": "sha256-6lX9Z0uHyYPrpFoRUnSmI/D7f+Nlah3Z/tQJ1fhtHZ0="
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3-aarch64.dmg",
+      "hash": "sha256-FyAee/hTE2ErpedkT4sik8D8lRN+LkQoeflImd+OxzU="
     }
   }
 }
diff --git a/pkgs/by-name/go/goland/version.json b/pkgs/by-name/go/goland/version.json
index e7fc60eef0d9..a3da25ca6de6 100644
--- a/pkgs/by-name/go/goland/version.json
+++ b/pkgs/by-name/go/goland/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.2.4",
-  "buildNumber": "262.11879.101",
+  "version": "2026.3",
+  "buildNumber": "263.7307.211",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/go/goland-2026.2.4.tar.gz",
-      "hash": "sha256-LZ7ZZrYwxGQEYgnwVxctLI260PGIc4oNRlyWDa6rgU0="
+      "url": "https://download.jetbrains.com/go/goland-2026.3.tar.gz",
+      "hash": "sha256-9pgWeRYluzNLHenYDOR6OMCqkJURUYRu6omeGjWhWhk="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/go/goland-2026.2.4-aarch64.tar.gz",
-      "hash": "sha256-N0g/RqQa3TtfMZzBCStZEsT0A24/qJ2M/vO+kJoX/2Y="
+      "url": "https://download.jetbrains.com/go/goland-2026.3-aarch64.tar.gz",
+      "hash": "sha256-YPSBrWWz8ssD3PyxOuCpcZqURZezXUvz6E2nUCpHi6U="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/go/goland-2026.2.4-aarch64.dmg",
-      "hash": "sha256-ujfGHkY392etAdf4jsqfj4eBOOIBW00vF4ZAZRlkqzM="
+      "url": "https://download.jetbrains.com/go/goland-2026.3-aarch64.dmg",
+      "hash": "sha256-j4NyfH3Qy91Qv6DkPMgeRP4NTeHnb2NLGaNlzHyGeCc="
     }
   }
 }
diff --git a/pkgs/by-name/je/jetbrains-gateway/version.json b/pkgs/by-name/je/jetbrains-gateway/version.json
index 74725cbaf156..c20e0809cea8 100644
--- a/pkgs/by-name/je/jetbrains-gateway/version.json
+++ b/pkgs/by-name/je/jetbrains-gateway/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.2.4",
-  "buildNumber": "262.11879.99",
+  "version": "2026.3",
+  "buildNumber": "263.7307.184",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2.4.tar.gz",
-      "hash": "sha256-1yA0qzvMK52dBWi29X8qxy/IYy1110qm+JmV6KPzbc8="
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.3.tar.gz",
+      "hash": "sha256-RAs5Yd3/hbNlWJXjEKaRIAlhpGu2vC1xHZAxdzvforY="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2.4-aarch64.tar.gz",
-      "hash": "sha256-srGWcObMISv6U4yzf/+jT0K4CfBaUb2jnXtPmTkMXhs="
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.3-aarch64.tar.gz",
+      "hash": "sha256-hCP/a7HeSHqFNcY8dqkJBbhRx3IQalRakuWzvl66ArM="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2.4-aarch64.dmg",
-      "hash": "sha256-tY9DqwG+k9CDU8QZhKtOSfe8bRifxFViSetrPtqQ09A="
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.3-aarch64.dmg",
+      "hash": "sha256-hhPTakmE7/MtKvtWt45iL6fW3LjtEzMk47D+eIzsQWs="
     }
   }
 }
diff --git a/pkgs/by-name/je/jetbrains-mps/version.json b/pkgs/by-name/je/jetbrains-mps/version.json
index c4521cf5e4ce..3199e9bac3fa 100644
--- a/pkgs/by-name/je/jetbrains-mps/version.json
+++ b/pkgs/by-name/je/jetbrains-mps/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.1.2",
-  "buildNumber": "261.27258.1085",
+  "version": "2026.2",
+  "buildNumber": "262.11879.701",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.2.tar.gz",
-      "hash": "sha256-KVAZUyqve4Tg52bzDlmMlhUqZiT0mmctAo5YZ3VoLVw="
+      "url": "https://download.jetbrains.com/mps/2026.2/MPS-2026.2.tar.gz",
+      "hash": "sha256-zgzyDheO/FoBS5Bm6ysvzlNKFkE4vz0a5eXRFyK/TPg="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.2.tar.gz",
-      "hash": "sha256-KVAZUyqve4Tg52bzDlmMlhUqZiT0mmctAo5YZ3VoLVw="
+      "url": "https://download.jetbrains.com/mps/2026.2/MPS-2026.2.tar.gz",
+      "hash": "sha256-zgzyDheO/FoBS5Bm6ysvzlNKFkE4vz0a5eXRFyK/TPg="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.2-macos-aarch64.dmg",
-      "hash": "sha256-0wl/g5fafmQJ4B6qV2DU+ABECq+QrFkf3fXYqw3Leac="
+      "url": "https://download.jetbrains.com/mps/2026.2/MPS-2026.2-macos-aarch64.dmg",
+      "hash": "sha256-O9Aa33zwTFHms0eKfxNwr331EQEu17h5AnVa0OKAbMU="
     }
   }
 }
diff --git a/pkgs/by-name/ri/rider/version.json b/pkgs/by-name/ri/rider/version.json
index 23b6b9e952b4..a527911fcd32 100644
--- a/pkgs/by-name/ri/rider/version.json
+++ b/pkgs/by-name/ri/rider/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.2.4",
-  "buildNumber": "262.11879.110",
+  "version": "2026.3",
+  "buildNumber": "263.7307.258",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.4.tar.gz",
-      "hash": "sha256-blrHI4pblfkFuaFATELrTXvFVm2VB1CwB48gvXij9Zk="
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.3.tar.gz",
+      "hash": "sha256-Hvx0/9CuHt8UN7NWKezwhi65dGQwxDE+bu9AhXUWXCE="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.4-aarch64.tar.gz",
-      "hash": "sha256-raqtxC2/4u+o46qW5Ie6e36jOFi2vBqtisUCQgVVXs0="
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.3-aarch64.tar.gz",
+      "hash": "sha256-oKIlVdU+8dqK+7UVZ4H96Kc7AJd9+aIN+Y6G2k5Qux0="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.4-aarch64.dmg",
-      "hash": "sha256-St/VQmkd7mlOgmNqWD2/aBYn1YK4/EGrns74gYG1Mew="
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.3-aarch64.dmg",
+      "hash": "sha256-NxllC7K/Dw+S5UcgyfEgn96dG7MFQZNXgnYh9J1UN7s="
     }
   }
 }
diff --git a/pkgs/by-name/ru/ruby-mine/version.json b/pkgs/by-name/ru/ruby-mine/version.json
index 8c05bef3e732..330bff112636 100644
--- a/pkgs/by-name/ru/ruby-mine/version.json
+++ b/pkgs/by-name/ru/ruby-mine/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.2.4",
-  "buildNumber": "262.11879.97",
+  "version": "2026.3",
+  "buildNumber": "263.7307.205",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2026.2.4.tar.gz",
-      "hash": "sha256-Zk90LP0wGgVcO7xP/H3iLvEy3fVZJZuoFx2Sn9xGD0o="
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2026.3.tar.gz",
+      "hash": "sha256-5hiwH5oBiQ9jdy3OsUF9zxh/WQ3jgWRBI2QpGxvnd3A="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2026.2.4-aarch64.tar.gz",
-      "hash": "sha256-/ALamV/6nwp7mku5NvuM6XMhWZmFif700hZx7OYD8M8="
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2026.3-aarch64.tar.gz",
+      "hash": "sha256-zJqiKEvbz2sbTY66q7P0HNx2jP4seEMgv1AWAYSaj1w="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2026.2.4-aarch64.dmg",
-      "hash": "sha256-Ocm5nntn4Kq+xffIpv/asNuEXR99mY1H+YE/7ANDafc="
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2026.3-aarch64.dmg",
+      "hash": "sha256-DYLce9SoOeg9kbG1F7Sjwu6K7QB1nm3doi8UoU7XZ+w="
     }
   }
 }
diff --git a/pkgs/by-name/ru/rust-rover/version.json b/pkgs/by-name/ru/rust-rover/version.json
index ab08f925338b..71ba29712460 100644
--- a/pkgs/by-name/ru/rust-rover/version.json
+++ b/pkgs/by-name/ru/rust-rover/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.3",
-  "buildNumber": "263.7307.214",
+  "version": "2026.3.1",
+  "buildNumber": "263.7307.313",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2026.3.tar.gz",
-      "hash": "sha256-jG8idKWnTfkWq6lhHc3La5BFF/zBLRQmVxeWfb1l8p4="
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2026.3.1.tar.gz",
+      "hash": "sha256-MXBXmDczsIYw2LcFaZrgCaI7a4ITrN9wdbERJZj9iww="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2026.3-aarch64.tar.gz",
-      "hash": "sha256-x593MW3PYaGDL1UgLxyVxwyetmWGrtOgZsNgmurPqfA="
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2026.3.1-aarch64.tar.gz",
+      "hash": "sha256-+XoFaMURDZQmtDxhLGqYbqoqcGSct8oufxaNTbjW5W0="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2026.3-aarch64.dmg",
-      "hash": "sha256-15nVngJ6OmAhIMCVXic4kWfNTWitLvF8jzGu4nElJc4="
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2026.3.1-aarch64.dmg",
+      "hash": "sha256-Bf0P6VXfKRxneaL0pADz4lWstw6ePFA5rXoCmYxFALg="
     }
   }
 }
diff --git a/pkgs/by-name/we/webstorm/version.json b/pkgs/by-name/we/webstorm/version.json
index 35d1acaf9cc1..f5d308385d69 100644
--- a/pkgs/by-name/we/webstorm/version.json
+++ b/pkgs/by-name/we/webstorm/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.2.4",
-  "buildNumber": "262.11879.105",
+  "version": "2026.3",
+  "buildNumber": "263.7307.202",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2026.2.4.tar.gz",
-      "hash": "sha256-ct9lL2zwDxHxvhWCJo04Wk2MFJnmFCHbiDn1Y+IIALA="
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2026.3.tar.gz",
+      "hash": "sha256-YreKZC2JYrQ79CBVj6H8u+4DnQPWkNfnPwLBRQyLWYI="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2026.2.4-aarch64.tar.gz",
-      "hash": "sha256-wG/6FoATE7cd7yh2FmQxuZO6+zt4gtiZfBYTz8S8waM="
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2026.3-aarch64.tar.gz",
+      "hash": "sha256-XiXzvuUe+fKoWPW5T7PMzsdmxVqa1boVVdqw4MxSz8E="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2026.2.4-aarch64.dmg",
-      "hash": "sha256-NT1/IzG+aXhn3DnmHu+BfSSATz/d0ANIlN8WKCw2+4U="
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2026.3-aarch64.dmg",
+      "hash": "sha256-0zP69nEmscF45Y8bQokx1LQAv/b9byVCUfAOVEKglHc="
     }
   }
 }
