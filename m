From: "qzylinra" <225773816+qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flutter338: 3.38.7 -> 3.38.8
Date: Tue, 27 Jan 2026 22:18:28 +0000
Message-ID: <484548.patch.dab06e1ff364@nixpkgs.nixlore.dev>
In-Reply-To: <484548@nixpkgs.nixlore.dev>
References: <484548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484548/commits/dab06e1ff364d5b0bfe9f29d6d10c412dd44914e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/versions/3_38/data.json | 74 +++++++++----------
 1 file changed, 37 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/compilers/flutter/versions/3_38/data.json b/pkgs/development/compilers/flutter/versions/3_38/data.json
index 1767260d8c3c..73ef9981c77a 100644
--- a/pkgs/development/compilers/flutter/versions/3_38/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_38/data.json
@@ -1,17 +1,17 @@
 {
-  "version": "3.38.7",
-  "engineVersion": "78fc3012e45889657f72359b005af7beac47ba3d",
+  "version": "3.38.8",
+  "engineVersion": "db373eb85a06eb3d706af362a45d42d0972f4b46",
   "engineSwiftShaderHash": "sha256-ATVcuxqPHqHOWYyO7DoX9LdgUiO3INUi7m9Mc6ccc1M=",
   "engineSwiftShaderRev": "d040a5bab638bf7c226235c95787ba6288bb6416",
   "channel": "stable",
   "engineHashes": {
     "aarch64-linux": {
-      "aarch64-linux": "sha256-bsC6dzVGf9JsfwGjn7FRC4EqjgBl6VDzpHDlgDTTZuI=",
-      "x86_64-linux": "sha256-bsC6dzVGf9JsfwGjn7FRC4EqjgBl6VDzpHDlgDTTZuI="
+      "aarch64-linux": "sha256-+W0t0hB374hb4wfseHJSlbe89TBDggOJ0J+jYAdpdHw=",
+      "x86_64-linux": "sha256-+W0t0hB374hb4wfseHJSlbe89TBDggOJ0J+jYAdpdHw="
     },
     "x86_64-linux": {
-      "aarch64-linux": "sha256-Bl3xaFAWNj93Vxz6lM1g7mkU30eK9X+5aiO/Wj5wj5A=",
-      "x86_64-linux": "sha256-Bl3xaFAWNj93Vxz6lM1g7mkU30eK9X+5aiO/Wj5wj5A="
+      "aarch64-linux": "sha256-YALndoVgrEGGLisYnDKQU9bU9XM16cdBji5IKKCK2xk=",
+      "x86_64-linux": "sha256-YALndoVgrEGGLisYnDKQU9bU9XM16cdBji5IKKCK2xk="
     }
   },
   "dartVersion": "3.10.7",
@@ -21,53 +21,53 @@
     "x86_64-darwin": "sha256-L5zxNiNlUmv0jlehqWbKiIU2ckpcUR9lzby36L15VHU=",
     "aarch64-darwin": "sha256-HdZWlVSDaohuTUnzN+H8q2kPssj7omxt6sWch/kkL+o="
   },
-  "flutterHash": "sha256-rxAvZ1UdrP17nURjdm3ixkDwqLuCa0uAQKs/X/fcgpg=",
+  "flutterHash": "sha256-SOVPHA6m2uZznom+WdzpLQse1ilGKEs83vLmBs42034=",
   "artifactHashes": {
     "android": {
-      "aarch64-darwin": "sha256-KzBx+xKhW6emToEmxbQjuOlSTK1NMYpcL7Uuuc4gvik=",
-      "aarch64-linux": "sha256-hmpOFNtR8DiC8Fo77L1GDO+07nxolmLkYARoyC+yLVo=",
-      "x86_64-darwin": "sha256-KzBx+xKhW6emToEmxbQjuOlSTK1NMYpcL7Uuuc4gvik=",
-      "x86_64-linux": "sha256-hmpOFNtR8DiC8Fo77L1GDO+07nxolmLkYARoyC+yLVo="
+      "aarch64-darwin": "sha256-N/grbYXaY6VaVi+NcdMIQUL98+1Koa58IcdVV3GskcA=",
+      "aarch64-linux": "sha256-riHPb+BmFnyJUCTXXxWo6TGRnbsKdzELTq5tUbK/0gk=",
+      "x86_64-darwin": "sha256-N/grbYXaY6VaVi+NcdMIQUL98+1Koa58IcdVV3GskcA=",
+      "x86_64-linux": "sha256-riHPb+BmFnyJUCTXXxWo6TGRnbsKdzELTq5tUbK/0gk="
     },
     "fuchsia": {
-      "aarch64-darwin": "sha256-RRs/AyOAGH14/dIi21X33brN4rlL6XdoiwcoACjm2QY=",
-      "aarch64-linux": "sha256-RRs/AyOAGH14/dIi21X33brN4rlL6XdoiwcoACjm2QY=",
-      "x86_64-darwin": "sha256-RRs/AyOAGH14/dIi21X33brN4rlL6XdoiwcoACjm2QY=",
-      "x86_64-linux": "sha256-RRs/AyOAGH14/dIi21X33brN4rlL6XdoiwcoACjm2QY="
+      "aarch64-darwin": "sha256-Za7buZDDh9hJG75Mj7o+OVVZhuarl2fY/I3AWpMRyuQ=",
+      "aarch64-linux": "sha256-Za7buZDDh9hJG75Mj7o+OVVZhuarl2fY/I3AWpMRyuQ=",
+      "x86_64-darwin": "sha256-Za7buZDDh9hJG75Mj7o+OVVZhuarl2fY/I3AWpMRyuQ=",
+      "x86_64-linux": "sha256-Za7buZDDh9hJG75Mj7o+OVVZhuarl2fY/I3AWpMRyuQ="
     },
     "ios": {
-      "aarch64-darwin": "sha256-CVVwxlJf4RHxTgyuQnRm/LCUeJmOPBgWNyuDomHSctw=",
-      "aarch64-linux": "sha256-CVVwxlJf4RHxTgyuQnRm/LCUeJmOPBgWNyuDomHSctw=",
-      "x86_64-darwin": "sha256-CVVwxlJf4RHxTgyuQnRm/LCUeJmOPBgWNyuDomHSctw=",
-      "x86_64-linux": "sha256-CVVwxlJf4RHxTgyuQnRm/LCUeJmOPBgWNyuDomHSctw="
+      "aarch64-darwin": "sha256-znwKZ+Qya/ELhbNvSyIgdybkN/wBgKUcWd2A2K7PwXk=",
+      "aarch64-linux": "sha256-znwKZ+Qya/ELhbNvSyIgdybkN/wBgKUcWd2A2K7PwXk=",
+      "x86_64-darwin": "sha256-znwKZ+Qya/ELhbNvSyIgdybkN/wBgKUcWd2A2K7PwXk=",
+      "x86_64-linux": "sha256-znwKZ+Qya/ELhbNvSyIgdybkN/wBgKUcWd2A2K7PwXk="
     },
     "linux": {
-      "aarch64-darwin": "sha256-O6fIR0wKUpHMFBxTFjzEws6u9vwZ3P5oWBdeM18IFlo=",
-      "aarch64-linux": "sha256-O6fIR0wKUpHMFBxTFjzEws6u9vwZ3P5oWBdeM18IFlo=",
-      "x86_64-darwin": "sha256-ZGAR+bjdAXrAxo0GJj5NYGb+uzPk1BV0n+JDwlpMltA=",
-      "x86_64-linux": "sha256-ZGAR+bjdAXrAxo0GJj5NYGb+uzPk1BV0n+JDwlpMltA="
+      "aarch64-darwin": "sha256-OdVeSFVrv4tyUWHqfRhSNE7YC1Z7aru1nN+qdD34xsQ=",
+      "aarch64-linux": "sha256-OdVeSFVrv4tyUWHqfRhSNE7YC1Z7aru1nN+qdD34xsQ=",
+      "x86_64-darwin": "sha256-YNAinnjmKqwFGAQR9cxvDQF+mzePqSxS20eQGDepXi8=",
+      "x86_64-linux": "sha256-YNAinnjmKqwFGAQR9cxvDQF+mzePqSxS20eQGDepXi8="
     },
     "macos": {
-      "aarch64-darwin": "sha256-HQeMgmuBcZemxDgG2ykqmENj7I2kjp82pCwGIGW1ES4=",
-      "aarch64-linux": "sha256-HQeMgmuBcZemxDgG2ykqmENj7I2kjp82pCwGIGW1ES4=",
-      "x86_64-darwin": "sha256-HQeMgmuBcZemxDgG2ykqmENj7I2kjp82pCwGIGW1ES4=",
-      "x86_64-linux": "sha256-HQeMgmuBcZemxDgG2ykqmENj7I2kjp82pCwGIGW1ES4="
+      "aarch64-darwin": "sha256-brOAy7+RMV1ETP+VYudO28uLUzZjVUYz2UtKTh4Z1tM=",
+      "aarch64-linux": "sha256-brOAy7+RMV1ETP+VYudO28uLUzZjVUYz2UtKTh4Z1tM=",
+      "x86_64-darwin": "sha256-brOAy7+RMV1ETP+VYudO28uLUzZjVUYz2UtKTh4Z1tM=",
+      "x86_64-linux": "sha256-brOAy7+RMV1ETP+VYudO28uLUzZjVUYz2UtKTh4Z1tM="
     },
     "universal": {
-      "aarch64-darwin": "sha256-+bCK5vVzOwe49nMQ8fnLvjVOl9eoLuK9kGUYIn+M45g=",
-      "aarch64-linux": "sha256-Bm2ts/9S1LFka5GzmpzcOXc6PtW9wUKuKf/vIb5dOE8=",
-      "x86_64-darwin": "sha256-/VhgsmG5TxPi/GN01nUWM1gn75pUSnOxF9jgbucDOrQ=",
-      "x86_64-linux": "sha256-5r3cTuUkTwZNcQ0I/Erf7c22qek9gM/glhAX4H6DK1M="
+      "aarch64-darwin": "sha256-WvtXBpGiYFwftDUGPv1K1MTwgMgr9pYiNL0OVb5d6aU=",
+      "aarch64-linux": "sha256-Eind2loMk2FhiSStQz5ba3VTW/OE4CLTdi+iQjqt2Es=",
+      "x86_64-darwin": "sha256-xKogeQIrGaj7Cqm0F588sE9tGsW/2h1J8zRntLy59C4=",
+      "x86_64-linux": "sha256-smkYuoZJGkG2m2P3LcMv6+CwxQcMvWIa2EBUIDrF7wo="
     },
     "web": {
-      "aarch64-darwin": "sha256-zig2dDj0duSJjEgMJw4FqKFp9tSoCsp4UfjFxJXOo7I=",
-      "aarch64-linux": "sha256-zig2dDj0duSJjEgMJw4FqKFp9tSoCsp4UfjFxJXOo7I=",
-      "x86_64-darwin": "sha256-zig2dDj0duSJjEgMJw4FqKFp9tSoCsp4UfjFxJXOo7I=",
-      "x86_64-linux": "sha256-zig2dDj0duSJjEgMJw4FqKFp9tSoCsp4UfjFxJXOo7I="
+      "aarch64-darwin": "sha256-au5EMX9zvkCfw5mbJBvmK/bYyc09uL7JNGgeTWSEJ/o=",
+      "aarch64-linux": "sha256-au5EMX9zvkCfw5mbJBvmK/bYyc09uL7JNGgeTWSEJ/o=",
+      "x86_64-darwin": "sha256-au5EMX9zvkCfw5mbJBvmK/bYyc09uL7JNGgeTWSEJ/o=",
+      "x86_64-linux": "sha256-au5EMX9zvkCfw5mbJBvmK/bYyc09uL7JNGgeTWSEJ/o="
     },
     "windows": {
-      "x86_64-darwin": "sha256-GcIW0ulTqFgnHKqkcQynhbsSQ4HKdDTtjc3SKCuOJL8=",
-      "x86_64-linux": "sha256-GcIW0ulTqFgnHKqkcQynhbsSQ4HKdDTtjc3SKCuOJL8="
+      "x86_64-darwin": "sha256-36ixL59Vqph2QkbnesJDOPX9v5m/Epx6AAqvVKiM7sg=",
+      "x86_64-linux": "sha256-36ixL59Vqph2QkbnesJDOPX9v5m/Epx6AAqvVKiM7sg="
     }
   },
   "pubspecLock": {
