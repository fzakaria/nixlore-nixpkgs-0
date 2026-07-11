From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: 3.44.4 -> 3.44.9
Date: Sat, 11 Jul 2026 11:19:38 +0000
Message-ID: <540710.patch.f150a9693523@nixpkgs.nixlore.dev>
In-Reply-To: <540710@nixpkgs.nixlore.dev>
References: <540710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540710/commits/f150a96935237bb0e7b1184bedf33dc3e10edc6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/versions/3_44/data.json | 62 +++++++++----------
 1 file changed, 31 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/compilers/flutter/versions/3_44/data.json b/pkgs/development/compilers/flutter/versions/3_44/data.json
index a8de805e4bb6..9ea936b34a85 100644
--- a/pkgs/development/compilers/flutter/versions/3_44/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_44/data.json
@@ -1,17 +1,17 @@
 {
-  "version": "3.44.4",
-  "engineVersion": "a10d8ac38de835021c8d2f920dbf50a920ccc030",
+  "version": "3.44.9",
+  "engineVersion": "5a2a6a42cce67f965cf540fcecf616faca624aa1",
   "engineSwiftShaderHash": "sha256-qbtCl2nTpmtp9dnaoXc7rF3RqLnAZEmzw1BzPoCRWrc=",
   "engineSwiftShaderRev": "794b0cfce1d828d187637e6d932bae484fbe0976",
   "channel": "stable",
   "engineHashes": {
     "aarch64-linux": {
-      "aarch64-linux": "sha256-R9xvuvdeoHLX4K52S7lAQW8iA7DIuIMjjntk1RcMVR8=",
-      "x86_64-linux": "sha256-R9xvuvdeoHLX4K52S7lAQW8iA7DIuIMjjntk1RcMVR8="
+      "aarch64-linux": "sha256-hPquaOQuywWnebp9HO6IW2v9kONEiW5atu2HC50inkw=",
+      "x86_64-linux": "sha256-hPquaOQuywWnebp9HO6IW2v9kONEiW5atu2HC50inkw="
     },
     "x86_64-linux": {
-      "aarch64-linux": "sha256-zEbGTWZbsRG91YgHsyDU3wbXCLM0nk5TdbOAyjq1uMM=",
-      "x86_64-linux": "sha256-zEbGTWZbsRG91YgHsyDU3wbXCLM0nk5TdbOAyjq1uMM="
+      "aarch64-linux": "sha256-GOU7Sl5HgTLEpFv/EemyTOdjvmJNraQwBj0Q7uY741A=",
+      "x86_64-linux": "sha256-GOU7Sl5HgTLEpFv/EemyTOdjvmJNraQwBj0Q7uY741A="
     }
   },
   "dartVersion": "3.12.2",
@@ -20,47 +20,47 @@
     "aarch64-linux": "sha256-+CyD7OfRaAR1UN/UpmTkBxrHxIi923LcQxAsItfgtRg=",
     "aarch64-darwin": "sha256-zYdTko53trZlvXDc4OZLTsbS4v3hQdZAm7cWyKwfHAo="
   },
-  "flutterHash": "sha256-ohtjU+COfEqruLp2/RhJ/8Ssbp5OgPR9ont1HvkXGCY=",
+  "flutterHash": "sha256-XLOyEkCUHSWR30hCsRnV5kZV+XdyFqvQUUDoGL/papk=",
   "artifactHashes": {
     "android": {
-      "aarch64-darwin": "sha256-+CxZcjk4JpqDQPaj9ifo8tmlSz1x4vra/QO32k7h2Lc=",
-      "aarch64-linux": "sha256-y15KG7BW6OTAqTMXzmKHGvZlKYiVyJ92SCuASzdTpPo=",
-      "x86_64-linux": "sha256-y15KG7BW6OTAqTMXzmKHGvZlKYiVyJ92SCuASzdTpPo="
+      "aarch64-darwin": "sha256-wPrcae3sB5XqC/Qd3jXDaaMstRYYQtseMCXIm1QIk3w=",
+      "aarch64-linux": "sha256-OaTSrKgldgpnW0MhmzzVZyIrSeAXOIiBjgvan0RLPzM=",
+      "x86_64-linux": "sha256-OaTSrKgldgpnW0MhmzzVZyIrSeAXOIiBjgvan0RLPzM="
     },
     "fuchsia": {
-      "aarch64-darwin": "sha256-uv1eRF5BbuBx7fq5CNCWfWV23SILtDL0DkFCRR1l2Q4=",
-      "aarch64-linux": "sha256-uv1eRF5BbuBx7fq5CNCWfWV23SILtDL0DkFCRR1l2Q4=",
-      "x86_64-linux": "sha256-uv1eRF5BbuBx7fq5CNCWfWV23SILtDL0DkFCRR1l2Q4="
+      "aarch64-darwin": "sha256-+AtIg5ST4L3eyaKG33VbRMYwK/PH8zMKjYSBfdkfBDI=",
+      "aarch64-linux": "sha256-+AtIg5ST4L3eyaKG33VbRMYwK/PH8zMKjYSBfdkfBDI=",
+      "x86_64-linux": "sha256-+AtIg5ST4L3eyaKG33VbRMYwK/PH8zMKjYSBfdkfBDI="
     },
     "ios": {
-      "aarch64-darwin": "sha256-o5u/JFgQalrOJtNcL3a1E2cZtgMuF/WReRC8p0iCWO0=",
-      "aarch64-linux": "sha256-o5u/JFgQalrOJtNcL3a1E2cZtgMuF/WReRC8p0iCWO0=",
-      "x86_64-linux": "sha256-o5u/JFgQalrOJtNcL3a1E2cZtgMuF/WReRC8p0iCWO0="
+      "aarch64-darwin": "sha256-ASrBTIV7E9G61J3mKTlYunTQtuJoz9l91+uBSKgYC4o=",
+      "aarch64-linux": "sha256-ASrBTIV7E9G61J3mKTlYunTQtuJoz9l91+uBSKgYC4o=",
+      "x86_64-linux": "sha256-ASrBTIV7E9G61J3mKTlYunTQtuJoz9l91+uBSKgYC4o="
     },
     "linux": {
-      "aarch64-darwin": "sha256-lK50YsR5OtPSaQzo8nTbwAIY+45N4c+NQtZ6wvl0mR4=",
-      "aarch64-linux": "sha256-lK50YsR5OtPSaQzo8nTbwAIY+45N4c+NQtZ6wvl0mR4=",
-      "x86_64-linux": "sha256-fp9nlWsCoiFUNFoBm91fyIIcyfHWBNeZvip6IJOJlM8="
+      "aarch64-darwin": "sha256-x+gVY1wtHo5ppVJp5Q0Bj147gjeCwVjwBFxKEicKKR0=",
+      "aarch64-linux": "sha256-x+gVY1wtHo5ppVJp5Q0Bj147gjeCwVjwBFxKEicKKR0=",
+      "x86_64-linux": "sha256-WSEuT4l4E9NxduKl7PxcMHIS+bPdeio2r9dZ4kxSFnU="
     },
     "macos": {
-      "aarch64-darwin": "sha256-hjQfPc0URfsOHY4Eo8WtSVa8B4TVG6a3O3Lvy+RriyM=",
-      "aarch64-linux": "sha256-hjQfPc0URfsOHY4Eo8WtSVa8B4TVG6a3O3Lvy+RriyM=",
-      "x86_64-linux": "sha256-hjQfPc0URfsOHY4Eo8WtSVa8B4TVG6a3O3Lvy+RriyM="
+      "aarch64-darwin": "sha256-+JwIvB/bbWS8N9DYDtvorqkom2MIwSkgqdxvN/uHKao=",
+      "aarch64-linux": "sha256-+JwIvB/bbWS8N9DYDtvorqkom2MIwSkgqdxvN/uHKao=",
+      "x86_64-linux": "sha256-+JwIvB/bbWS8N9DYDtvorqkom2MIwSkgqdxvN/uHKao="
     },
     "universal": {
-      "aarch64-darwin": "sha256-EsVOhzp9lk5mKbGfatRR90mI+vBUy48xsOp0pCjniW0=",
-      "aarch64-linux": "sha256-Gsr4wH4zFf3DJWACtUBWt5YwftXgFMf7wtaazLMm3tc=",
-      "x86_64-linux": "sha256-IyfIP4DGU7SnPKwcnkWr4ePY2YAXcDOxNsergKrwbx0="
+      "aarch64-darwin": "sha256-wwyYss+FJHBgoyyc6o+2dCwM3H/F3ISncbpiEjM1uEY=",
+      "aarch64-linux": "sha256-mgEckimQIZxsq5ZhS+OaRrUFVpAAi9HFj84LbVyPZ/Q=",
+      "x86_64-linux": "sha256-oyueHEoGptZu5W6mA22SlYb+G20C0ITfBy5qg4BGpk4="
     },
     "web": {
-      "aarch64-darwin": "sha256-j8+RBHZakuXTks1najDti80ZQPtX+I2eiHylSRnT8gQ=",
-      "aarch64-linux": "sha256-j8+RBHZakuXTks1najDti80ZQPtX+I2eiHylSRnT8gQ=",
-      "x86_64-linux": "sha256-j8+RBHZakuXTks1najDti80ZQPtX+I2eiHylSRnT8gQ="
+      "aarch64-darwin": "sha256-iihWTghbJXWiGQqSV0qWu6bTdCFl0+KUZ8LfEMLfgXA=",
+      "aarch64-linux": "sha256-iihWTghbJXWiGQqSV0qWu6bTdCFl0+KUZ8LfEMLfgXA=",
+      "x86_64-linux": "sha256-iihWTghbJXWiGQqSV0qWu6bTdCFl0+KUZ8LfEMLfgXA="
     },
     "windows": {
-      "aarch64-darwin": "sha256-UGwi0jZNSkeRSxv5x//py236b6aUkvVDrATojt3eTR8=",
-      "aarch64-linux": "sha256-UGwi0jZNSkeRSxv5x//py236b6aUkvVDrATojt3eTR8=",
-      "x86_64-linux": "sha256-FdGT7vVxL2lSnaZ68chgJ379pdisIuM5FQOmysOCirY="
+      "aarch64-darwin": "sha256-ZhRNyo7c9rMwZ6pAM5KNa4h9HuHmiqhwpQse1ombNxc=",
+      "aarch64-linux": "sha256-ZhRNyo7c9rMwZ6pAM5KNa4h9HuHmiqhwpQse1ombNxc=",
+      "x86_64-linux": "sha256-eM65Ic8mSWePgLtIaGdkwrOW0FYgT3jT+QCY35MbVhY="
     }
   },
   "pubspecLock": {
