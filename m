From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter338: 3.38.0 -> 3.38.1
Date: Thu, 13 Nov 2025 19:23:19 +0000
Message-ID: <461343.patch.9eb85548b439@nixpkgs.nixlore.dev>
In-Reply-To: <461343@nixpkgs.nixlore.dev>
References: <461343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461343/commits/9eb85548b4395ff1b6d293a007781e7bf1d54b93
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/versions/3_38/data.json | 84 +++++++++----------
 1 file changed, 42 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/compilers/flutter/versions/3_38/data.json b/pkgs/development/compilers/flutter/versions/3_38/data.json
index 19ff77abb0b5..bf8f15047da0 100644
--- a/pkgs/development/compilers/flutter/versions/3_38/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_38/data.json
@@ -1,73 +1,73 @@
 {
-  "version": "3.38.0",
-  "engineVersion": "cb467e31a54207dc987aca5bb0941c4d2e3fd9ed",
+  "version": "3.38.1",
+  "engineVersion": "b5990e5ccc5e325fd24f0746e7d6689bbebc7c65",
   "engineSwiftShaderHash": "sha256-ATVcuxqPHqHOWYyO7DoX9LdgUiO3INUi7m9Mc6ccc1M=",
   "engineSwiftShaderRev": "d040a5bab638bf7c226235c95787ba6288bb6416",
   "channel": "stable",
   "engineHashes": {
     "aarch64-linux": {
-      "aarch64-linux": "sha256-R/xDU2bj7XvySvusVxAuufDGir1a0gnCsD53Nbu2+8I=",
-      "x86_64-linux": "sha256-R/xDU2bj7XvySvusVxAuufDGir1a0gnCsD53Nbu2+8I="
+      "aarch64-linux": "sha256-k1MChPczIgDXBpvtROmgBr6i7Rj6c0gb+MRQ71yMtWo=",
+      "x86_64-linux": "sha256-k1MChPczIgDXBpvtROmgBr6i7Rj6c0gb+MRQ71yMtWo="
     },
     "x86_64-linux": {
-      "aarch64-linux": "sha256-XsaWA5RLpdEetSko834cnlqrN81JHnZSUcstmrQf+s0=",
-      "x86_64-linux": "sha256-XsaWA5RLpdEetSko834cnlqrN81JHnZSUcstmrQf+s0="
+      "aarch64-linux": "sha256-zC3qCWFEzOpy2Qm3rvc9O5ceBfJe5sszj7yYqN5kQxg=",
+      "x86_64-linux": "sha256-zC3qCWFEzOpy2Qm3rvc9O5ceBfJe5sszj7yYqN5kQxg="
     }
   },
-  "dartVersion": "3.10.0-290.4.beta",
+  "dartVersion": "3.10.0",
   "dartHash": {
-    "x86_64-linux": "sha256-BCJCTY+GW/bAOKm7VwJDbBQWTyK6UM4B0EfJYadthbQ=",
-    "aarch64-linux": "sha256-8XMLSwMZptD68Cy/CBdqhghg+G8oEyB4gfmynVlBm6A=",
-    "x86_64-darwin": "sha256-kqABjGtoIM61fBkyA8p772lw9Eom/qEFJblN6q9fuzU=",
-    "aarch64-darwin": "sha256-m71JDsQlStgbQoOxq2Nk9bu+5QCpaatAjfY3VlGYWZE="
+    "x86_64-linux": "sha256-dumMqhDExawOSG1rtn20JjYGznkZ0wnWPRYDCaU4YyI=",
+    "aarch64-linux": "sha256-sRm3I5WWPQzAY3weL2X3ODy56ma7iNl8CQ3O9t+WWwc=",
+    "x86_64-darwin": "sha256-JGagsvbSvdoooUnMJfIB2Kq3nMK2ccdtiyv2H7Ud9Ek=",
+    "aarch64-darwin": "sha256-UxOEe9g1tAURWX29qPvngPRwyvPD6xO/0HsIAT9NUsc="
   },
-  "flutterHash": "sha256-1vfWfkKYWuPo3Quy6Whx3C5N9ib1sQBsJBaxCGPxt6I=",
+  "flutterHash": "sha256-dhMbWCyzAFiLSLwjjKHE4nYCPTBwzAGmSiQm9Tedrnw=",
   "artifactHashes": {
     "android": {
-      "aarch64-darwin": "sha256-gt3qj5v0T+J+xs0saDtZIgxTZkgEx0qyggkLdtkkOl8=",
-      "aarch64-linux": "sha256-sy5QY9i7Mt11ELq793LaTkhgyZuI66ayzt3mG4+liAk=",
-      "x86_64-darwin": "sha256-gt3qj5v0T+J+xs0saDtZIgxTZkgEx0qyggkLdtkkOl8=",
-      "x86_64-linux": "sha256-sy5QY9i7Mt11ELq793LaTkhgyZuI66ayzt3mG4+liAk="
+      "aarch64-darwin": "sha256-zJrTSNU6tTrWHKO9lAdugbqVI+ag8m5PPTj+EoqlkBw=",
+      "aarch64-linux": "sha256-uBflNTsWTJ6CfFJcSenNrMYed1so/cJ0e4ZsE4h4RnA=",
+      "x86_64-darwin": "sha256-zJrTSNU6tTrWHKO9lAdugbqVI+ag8m5PPTj+EoqlkBw=",
+      "x86_64-linux": "sha256-uBflNTsWTJ6CfFJcSenNrMYed1so/cJ0e4ZsE4h4RnA="
     },
     "fuchsia": {
-      "aarch64-darwin": "sha256-y7nH2IHaY174h8Q5h7+IS7XFBf6HLtp4zDeSIhPIYd8=",
-      "aarch64-linux": "sha256-y7nH2IHaY174h8Q5h7+IS7XFBf6HLtp4zDeSIhPIYd8=",
-      "x86_64-darwin": "sha256-y7nH2IHaY174h8Q5h7+IS7XFBf6HLtp4zDeSIhPIYd8=",
-      "x86_64-linux": "sha256-y7nH2IHaY174h8Q5h7+IS7XFBf6HLtp4zDeSIhPIYd8="
+      "aarch64-darwin": "sha256-PrRPCCiCwhXAd5cziKaTzEdbeVA+z3pbMYesxyGQSLo=",
+      "aarch64-linux": "sha256-PrRPCCiCwhXAd5cziKaTzEdbeVA+z3pbMYesxyGQSLo=",
+      "x86_64-darwin": "sha256-PrRPCCiCwhXAd5cziKaTzEdbeVA+z3pbMYesxyGQSLo=",
+      "x86_64-linux": "sha256-PrRPCCiCwhXAd5cziKaTzEdbeVA+z3pbMYesxyGQSLo="
     },
     "ios": {
-      "aarch64-darwin": "sha256-NGIXOFMvBaNUS3tbIyeummn2fvo7j3sRYlbNGjyRx1M=",
-      "aarch64-linux": "sha256-NGIXOFMvBaNUS3tbIyeummn2fvo7j3sRYlbNGjyRx1M=",
-      "x86_64-darwin": "sha256-NGIXOFMvBaNUS3tbIyeummn2fvo7j3sRYlbNGjyRx1M=",
-      "x86_64-linux": "sha256-NGIXOFMvBaNUS3tbIyeummn2fvo7j3sRYlbNGjyRx1M="
+      "aarch64-darwin": "sha256-g5CstaAdXB+/x/LmRtiUocHE0YIkYxC6huUp7QsQh24=",
+      "aarch64-linux": "sha256-g5CstaAdXB+/x/LmRtiUocHE0YIkYxC6huUp7QsQh24=",
+      "x86_64-darwin": "sha256-g5CstaAdXB+/x/LmRtiUocHE0YIkYxC6huUp7QsQh24=",
+      "x86_64-linux": "sha256-g5CstaAdXB+/x/LmRtiUocHE0YIkYxC6huUp7QsQh24="
     },
     "linux": {
-      "aarch64-darwin": "sha256-nxUx89QYIq7LnTYKyNKhV1awsTtxWrl3SyYmE+9ndNA=",
-      "aarch64-linux": "sha256-nxUx89QYIq7LnTYKyNKhV1awsTtxWrl3SyYmE+9ndNA=",
-      "x86_64-darwin": "sha256-RfKUykeZNoL1o3nwEq5i+7Zih/ZzOFMJZLULGqcKZV8=",
-      "x86_64-linux": "sha256-RfKUykeZNoL1o3nwEq5i+7Zih/ZzOFMJZLULGqcKZV8="
+      "aarch64-darwin": "sha256-nv7njA18tqECH8yxDNLHUL9ilX52yP/OQaXiGFoRnaA=",
+      "aarch64-linux": "sha256-nv7njA18tqECH8yxDNLHUL9ilX52yP/OQaXiGFoRnaA=",
+      "x86_64-darwin": "sha256-wl5xlePB+NSvxrplay90M241tDx0iMNV6Numh8CLU1g=",
+      "x86_64-linux": "sha256-wl5xlePB+NSvxrplay90M241tDx0iMNV6Numh8CLU1g="
     },
     "macos": {
-      "aarch64-darwin": "sha256-abKCt+CSr4Rp6WU8k9ZW7PFi77JxvvQjHLpxU3LpYOA=",
-      "aarch64-linux": "sha256-abKCt+CSr4Rp6WU8k9ZW7PFi77JxvvQjHLpxU3LpYOA=",
-      "x86_64-darwin": "sha256-abKCt+CSr4Rp6WU8k9ZW7PFi77JxvvQjHLpxU3LpYOA=",
-      "x86_64-linux": "sha256-abKCt+CSr4Rp6WU8k9ZW7PFi77JxvvQjHLpxU3LpYOA="
+      "aarch64-darwin": "sha256-i+M/VWJ0mRbKFVElRwmKDBy5ShNLrV1DwY9WYSyOfV0=",
+      "aarch64-linux": "sha256-i+M/VWJ0mRbKFVElRwmKDBy5ShNLrV1DwY9WYSyOfV0=",
+      "x86_64-darwin": "sha256-i+M/VWJ0mRbKFVElRwmKDBy5ShNLrV1DwY9WYSyOfV0=",
+      "x86_64-linux": "sha256-i+M/VWJ0mRbKFVElRwmKDBy5ShNLrV1DwY9WYSyOfV0="
     },
     "universal": {
-      "aarch64-darwin": "sha256-F6FV3Abx9LoTdUL89wFtiULGNY0UeWJCidQVz+Ilm7E=",
-      "aarch64-linux": "sha256-byJU21sgdJQMr82jNQAaztmwXPYixUXJQqMnavralvw=",
-      "x86_64-darwin": "sha256-NCtsRLArB0Y8AJ/ES7qEnsHnyC2snuQ2Wd7JrsBuqsY=",
-      "x86_64-linux": "sha256-x3Qz0n95KHs3week3HahnUrwqiOxy3eoohectLhezgA="
+      "aarch64-darwin": "sha256-DNTjePDjMRrKNfd/KgkrSIPTVrsT+FBQMhu1Kwga/w4=",
+      "aarch64-linux": "sha256-i0cFdVr2Ioq3tX+DrIOpsG0CSbzI2Dk3n4ZYFSJoTlI=",
+      "x86_64-darwin": "sha256-bwQ3/AdLITsif8xFGv18M7PNe7tx/f9Kmqlfc12K09A=",
+      "x86_64-linux": "sha256-Alkgkrpk4hYUGJAceG9C7BEyy/U184JUIcXo7Gnv4+4="
     },
     "web": {
-      "aarch64-darwin": "sha256-QjeD8GqiWDT3YNks1BZ8FQ7fOqbWcQG3vqQ7jgyccZE=",
-      "aarch64-linux": "sha256-QjeD8GqiWDT3YNks1BZ8FQ7fOqbWcQG3vqQ7jgyccZE=",
-      "x86_64-darwin": "sha256-QjeD8GqiWDT3YNks1BZ8FQ7fOqbWcQG3vqQ7jgyccZE=",
-      "x86_64-linux": "sha256-QjeD8GqiWDT3YNks1BZ8FQ7fOqbWcQG3vqQ7jgyccZE="
+      "aarch64-darwin": "sha256-MJlP4ZW37fwfmpR1TZVS9hXP/yrcjKorELHAS/CWu+Q=",
+      "aarch64-linux": "sha256-MJlP4ZW37fwfmpR1TZVS9hXP/yrcjKorELHAS/CWu+Q=",
+      "x86_64-darwin": "sha256-MJlP4ZW37fwfmpR1TZVS9hXP/yrcjKorELHAS/CWu+Q=",
+      "x86_64-linux": "sha256-MJlP4ZW37fwfmpR1TZVS9hXP/yrcjKorELHAS/CWu+Q="
     },
     "windows": {
-      "x86_64-darwin": "sha256-Vg7hhLhnq9k52Pov5BwCoSoKYD3EQSNZZtExgL9n/5U=",
-      "x86_64-linux": "sha256-Vg7hhLhnq9k52Pov5BwCoSoKYD3EQSNZZtExgL9n/5U="
+      "x86_64-darwin": "sha256-CmWnfdsLUoEzAJEBRF4kqi/MDhhvEh4er+bmFwxRAw4=",
+      "x86_64-linux": "sha256-CmWnfdsLUoEzAJEBRF4kqi/MDhhvEh4er+bmFwxRAw4="
     }
   },
   "pubspecLock": {
