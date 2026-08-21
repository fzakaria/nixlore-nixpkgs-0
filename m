From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-aiobotocore-*: 3.8.0 -> 3.9.0
Date: Fri, 21 Aug 2026 23:57:11 +0000
Message-ID: <555240.patch.d03f154cf20a@nixpkgs.nixlore.dev>
In-Reply-To: <555240@nixpkgs.nixlore.dev>
References: <555240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555240/commits/d03f154cf20a55b70ce86a9da7f09a7f47e96211
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../types-aiobotocore-packages/default.nix    | 1316 ++++++++---------
 1 file changed, 658 insertions(+), 658 deletions(-)

diff --git a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
index 598d800dfadf..c63325747e4b 100644
--- a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
+++ b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
@@ -56,632 +56,632 @@ let
 in
 {
   types-aiobotocore-accessanalyzer =
-    buildTypesAiobotocorePackage "accessanalyzer" "3.8.0"
-      "sha256-TV/lWv8KMkb0PV34/8ZqbrrFFtlonAJnuh8AuLP3TUk=";
+    buildTypesAiobotocorePackage "accessanalyzer" "3.9.0"
+      "sha256-MG6QpxeFraAvChkbyX/uZNiFpD/lKHyqT08iHepmAaI=";
 
   types-aiobotocore-account =
-    buildTypesAiobotocorePackage "account" "3.8.0"
-      "sha256-6KonHXkKVD9Hhwx1pfFzQ0ggtBnxajQqcIsKocnA13k=";
+    buildTypesAiobotocorePackage "account" "3.9.0"
+      "sha256-FfNsxg/g3L5S5Hmt6aJuonMoPC/oFtUkXJSLbtmo6Q0=";
 
   types-aiobotocore-acm =
-    buildTypesAiobotocorePackage "acm" "3.8.0"
-      "sha256-bk4YJ7KUJZjOe/WPxQbTr/QwcJ3sQxqvn+MHvAGxiyQ=";
+    buildTypesAiobotocorePackage "acm" "3.9.0"
+      "sha256-JrqvtI64fe+rZmWAUoWOa2UAs2GlT4CfaKdGRntwd5M=";
 
   types-aiobotocore-acm-pca =
-    buildTypesAiobotocorePackage "acm-pca" "3.8.0"
-      "sha256-MQ0QMD3+FPIRpB/AoakZ7TOuhnrkN74WS2gNN8SiIxw=";
+    buildTypesAiobotocorePackage "acm-pca" "3.9.0"
+      "sha256-nITmL41478u0+DvhNB/ktFl1DHIAEEs3WJVuX1vVq5g=";
 
   types-aiobotocore-aiops =
-    buildTypesAiobotocorePackage "aiops" "3.8.0"
-      "sha256-xQ6WWOfQGzD9N3yz+wJX6AD2bNTnFQbAt4aJeVVJxxs=";
+    buildTypesAiobotocorePackage "aiops" "3.9.0"
+      "sha256-w+TkGMKzHAjwWU4fdJcAKKzaOuJeiGv32Spd07He6lw=";
 
   types-aiobotocore-alexaforbusiness =
     buildTypesAiobotocorePackage "alexaforbusiness" "2.13.0"
       "sha256-+w/InoQR2aZ5prieGhgEEp7auBiSSghG5zIIHY5Kyao=";
 
   types-aiobotocore-amp =
-    buildTypesAiobotocorePackage "amp" "3.8.0"
-      "sha256-oT0eyLJ3yVoZEEhlyJSSgocr5qM4ii6vUTIqzIk7V4w=";
+    buildTypesAiobotocorePackage "amp" "3.9.0"
+      "sha256-cK+Ire177TLyLSyjDb87hyuLzIvg9D9O98wzpGRDwi4=";
 
   types-aiobotocore-amplify =
-    buildTypesAiobotocorePackage "amplify" "3.8.0"
-      "sha256-ht3vfEic/yZlxJ+TEFdSp5sk6KQ8MwcvQ46jwLxujSc=";
+    buildTypesAiobotocorePackage "amplify" "3.9.0"
+      "sha256-EgNcHHmAInaiyrFqDWT+/5gudaxbpa3suOQqV7ORzEs=";
 
   types-aiobotocore-amplifybackend =
-    buildTypesAiobotocorePackage "amplifybackend" "3.8.0"
-      "sha256-ty6vtESwxpWfGEAh/NcaHW2Al/2rf7bH2iJVLbBuF7Y=";
+    buildTypesAiobotocorePackage "amplifybackend" "3.9.0"
+      "sha256-mmApCHApULR1cKbXTJILJm71Nzx1x/32j/Tf4FKcbzM=";
 
   types-aiobotocore-amplifyuibuilder =
-    buildTypesAiobotocorePackage "amplifyuibuilder" "3.8.0"
-      "sha256-f4Aull1pQhJueRWImvPSLfrisERpV7GP0Wbg7v7UDFA=";
+    buildTypesAiobotocorePackage "amplifyuibuilder" "3.9.0"
+      "sha256-zeeLz58LrKNm1+Ne9HpOho5IjsRr+cZzKakehuqW6Dk=";
 
   types-aiobotocore-apigateway =
-    buildTypesAiobotocorePackage "apigateway" "3.8.0"
-      "sha256-0SbZx9Y1w1z2lDuFn77435t57NSqZOBbH0bvYPLKN4o=";
+    buildTypesAiobotocorePackage "apigateway" "3.9.0"
+      "sha256-uLWq6aPyjOAtv5l2lEnS2TaPnVVLdUF/Z1bAFr9rhZw=";
 
   types-aiobotocore-apigatewaymanagementapi =
-    buildTypesAiobotocorePackage "apigatewaymanagementapi" "3.8.0"
-      "sha256-d3k//FfTL7CEtk/QHf+Nsy3tvLMfGnYkbIbA0S9CrjU=";
+    buildTypesAiobotocorePackage "apigatewaymanagementapi" "3.9.0"
+      "sha256-jxPONJ2FZdYNbdBIt2kAYCaiyeEb89HlQI8jiakv5GA=";
 
   types-aiobotocore-apigatewayv2 =
-    buildTypesAiobotocorePackage "apigatewayv2" "3.8.0"
-      "sha256-KmnUcsKSAh+HJ9PQbbD7ufGkE6TDE2gx62JEUNMQvaE=";
+    buildTypesAiobotocorePackage "apigatewayv2" "3.9.0"
+      "sha256-P3NwaMLkHDpE/MImdkECipaPxgCYU7vXkLKDJ8TLagE=";
 
   types-aiobotocore-appconfig =
-    buildTypesAiobotocorePackage "appconfig" "3.8.0"
-      "sha256-6nbInwY4CWKyD2U8U0TM4xh3as9DUh+wQXE1BztABuI=";
+    buildTypesAiobotocorePackage "appconfig" "3.9.0"
+      "sha256-idAKx6VX/bO9U9Z7S0fIX+7QP9N7QePrRzWR2spSrOo=";
 
   types-aiobotocore-appconfigdata =
-    buildTypesAiobotocorePackage "appconfigdata" "3.8.0"
-      "sha256-sU2IrkdaI8YnCqMAacTBVSiuEfpJ+gGlHbyng3Zyj1w=";
+    buildTypesAiobotocorePackage "appconfigdata" "3.9.0"
+      "sha256-O6xMeDngGWRQ1UK2hILa9nC18kyETBVaJ9RWJAuQnDY=";
 
   types-aiobotocore-appfabric =
-    buildTypesAiobotocorePackage "appfabric" "3.8.0"
-      "sha256-T1mhUU7YUeFAIMKNq7uSFTXmUWqRgucTOHmw4qyqPP4=";
+    buildTypesAiobotocorePackage "appfabric" "3.9.0"
+      "sha256-yYpmMA144fW2P9X3uoWqA76ldtE5VtmEDzGde1DMPlw=";
 
   types-aiobotocore-appflow =
-    buildTypesAiobotocorePackage "appflow" "3.8.0"
-      "sha256-+3vCZ3lc/CKoswelcu5H8nPTAiCN6D4vm0b3JCx86Pc=";
+    buildTypesAiobotocorePackage "appflow" "3.9.0"
+      "sha256-i0DDWjrIV6MHFlH8y3A+fHTnQY5MUonxwIs88NVjvSg=";
 
   types-aiobotocore-appintegrations =
-    buildTypesAiobotocorePackage "appintegrations" "3.8.0"
-      "sha256-vrkzCZHq1Fkuh98xek7ARK3mSzcUKtPlmvyqRI+X0wM=";
+    buildTypesAiobotocorePackage "appintegrations" "3.9.0"
+      "sha256-MKSvDBs4+njPOAcyOOj7zKflHWZRG1tNVgsSlZLwnf0=";
 
   types-aiobotocore-application-autoscaling =
-    buildTypesAiobotocorePackage "application-autoscaling" "3.8.0"
-      "sha256-dlRWwUGP0EE36e8hMyLnXkNUIzWiZYeUGvBYxDU737E=";
+    buildTypesAiobotocorePackage "application-autoscaling" "3.9.0"
+      "sha256-mGJsMpJHrtVwzctrOwAVfIxmfeJcq3gju0wc/cmZ4k8=";
 
   types-aiobotocore-application-insights =
-    buildTypesAiobotocorePackage "application-insights" "3.8.0"
-      "sha256-0FvVEbyV1pIdDJHdgtSozEGakX0rjYGV5yQXxJVVkbk=";
+    buildTypesAiobotocorePackage "application-insights" "3.9.0"
+      "sha256-S9EH6J9Mxzb9uPy1co5q8rOQzZ0c+Vg/tGui2wpAUcA=";
 
   types-aiobotocore-applicationcostprofiler =
-    buildTypesAiobotocorePackage "applicationcostprofiler" "3.8.0"
-      "sha256-6I6fPYnKf5sN7Of8bNNj46tuM2XCQ2qibtZ6qV6cmsU=";
+    buildTypesAiobotocorePackage "applicationcostprofiler" "3.9.0"
+      "sha256-SV5hef+c40ORZY96uDaCu3Jjt1kWXg3lzJUOPyUrVy8=";
 
   types-aiobotocore-appmesh =
-    buildTypesAiobotocorePackage "appmesh" "3.8.0"
-      "sha256-ZuSgLKSPpe6kJV30NYTF7Q4KyZ2Knqk1U+ipckeeUY0=";
+    buildTypesAiobotocorePackage "appmesh" "3.9.0"
+      "sha256-r49TJ42b5EPssoaV3g8Zzi1bqJuZ7OyYbBdK5fdSq1s=";
 
   types-aiobotocore-apprunner =
-    buildTypesAiobotocorePackage "apprunner" "3.8.0"
-      "sha256-Wvc2NQN6VNQpM8n/R00bD6Ajb1p7uRijkb/adOtA4sk=";
+    buildTypesAiobotocorePackage "apprunner" "3.9.0"
+      "sha256-g+UnSkDfbb7dOSAfD1pdBTxG3cQNMuJszgRVRA4RrmQ=";
 
   types-aiobotocore-appstream =
-    buildTypesAiobotocorePackage "appstream" "3.8.0"
-      "sha256-wLk87oe/TTowmJyrUA1FcGt7bDqljetWS8o5olTNeH8=";
+    buildTypesAiobotocorePackage "appstream" "3.9.0"
+      "sha256-IQj4IuEu3qMTUdj0TIwspyVjyVNU3FB0/eQnyWHjFWU=";
 
   types-aiobotocore-appsync =
-    buildTypesAiobotocorePackage "appsync" "3.8.0"
-      "sha256-ms4j+7e+wW2NggTdD4uWXifrMU/KSUqHBHTuyS8WIvU=";
+    buildTypesAiobotocorePackage "appsync" "3.9.0"
+      "sha256-MQ203kvYftEzlQmhIaG/KL1O+hSgTimNu3nqJUOv69k=";
 
   types-aiobotocore-arc-zonal-shift =
-    buildTypesAiobotocorePackage "arc-zonal-shift" "3.8.0"
-      "sha256-xvm9klK5RODs7943i6PLzCiqBV6JUxEUno20Ne4Ka8I=";
+    buildTypesAiobotocorePackage "arc-zonal-shift" "3.9.0"
+      "sha256-fEDGrYyh6Hz3gCJlJR0t6uVb3L0q6owV2j/sHlJelCQ=";
 
   types-aiobotocore-athena =
-    buildTypesAiobotocorePackage "athena" "3.8.0"
-      "sha256-xwYs8cbHp6l5gHsdX0g1XKc9WUWSPFGGnGWU1LslFcA=";
+    buildTypesAiobotocorePackage "athena" "3.9.0"
+      "sha256-Rd25e5p2kgNj8C2GQQoRLX3wagGHJgZXQO3AUASbvZY=";
 
   types-aiobotocore-auditmanager =
-    buildTypesAiobotocorePackage "auditmanager" "3.8.0"
-      "sha256-Q++4MqRw3IVYWy7Mn0ciDAY4ZGxkyGU2ZAgaNIFOO0A=";
+    buildTypesAiobotocorePackage "auditmanager" "3.9.0"
+      "sha256-VQXxLeLg3NCRwMo2Eje0vablDJF4n00+H4qvGj6tuS0=";
 
   types-aiobotocore-autoscaling =
-    buildTypesAiobotocorePackage "autoscaling" "3.8.0"
-      "sha256-BomjS9wFU73VAoP3IeFbxzWiDmgp7lLD+th6emvohtY=";
+    buildTypesAiobotocorePackage "autoscaling" "3.9.0"
+      "sha256-o7d1nmkvVMmuKazB3oo+BvulnXS44qMOPUNvW4TBKGY=";
 
   types-aiobotocore-autoscaling-plans =
-    buildTypesAiobotocorePackage "autoscaling-plans" "3.8.0"
-      "sha256-KB1ABluHwEMoyogjUSgA1+hOc+TijqtCPEZsegMPx0w=";
+    buildTypesAiobotocorePackage "autoscaling-plans" "3.9.0"
+      "sha256-zzeO7CbskYM6lx3wt3r4bE63HBipFaXOcNp5RMWH/mg=";
 
   types-aiobotocore-backup =
-    buildTypesAiobotocorePackage "backup" "3.8.0"
-      "sha256-1QJosVGi8DMj6wZhCJoKLw01RuSZs5ei8SMtKAzbPC4=";
+    buildTypesAiobotocorePackage "backup" "3.9.0"
+      "sha256-o/1rlso/wh85WrUEHVjMv/uolW+dwcBRw4t60b27YEw=";
 
   types-aiobotocore-backup-gateway =
-    buildTypesAiobotocorePackage "backup-gateway" "3.8.0"
-      "sha256-bUoHpi6tpHf56CjiXjFSvsv5EzHAhOoApYyOfCLJHE0=";
+    buildTypesAiobotocorePackage "backup-gateway" "3.9.0"
+      "sha256-Z6PgDZCJKYNx3UfPVL6lqsmUryw2hizICyhkF3MZ6r8=";
 
   types-aiobotocore-backupstorage =
     buildTypesAiobotocorePackage "backupstorage" "2.13.0"
       "sha256-YUKtBdBrdwL2yqDqOovvzDPbcv/sD8JLRnKz3Oh7iSU=";
 
   types-aiobotocore-batch =
-    buildTypesAiobotocorePackage "batch" "3.8.0"
-      "sha256-WIOGg5MevoWNkJCUYXST217IHsYL/Pl6yfsaFgWu2U8=";
+    buildTypesAiobotocorePackage "batch" "3.9.0"
+      "sha256-juWrwCLUWdGhYzW7E1TTP04Yr+LO7eiaSQdWJGtLR4U=";
 
   types-aiobotocore-billingconductor =
-    buildTypesAiobotocorePackage "billingconductor" "3.8.0"
-      "sha256-55414gq0mGUE9iRFRFEJLK+eWwhCnFEJP50AFU7RlLI=";
+    buildTypesAiobotocorePackage "billingconductor" "3.9.0"
+      "sha256-NSw9L2nm5qJrJO8kBCRSOZO7n9pk4zS+0ZHv7gXm230=";
 
   types-aiobotocore-braket =
-    buildTypesAiobotocorePackage "braket" "3.8.0"
-      "sha256-QDqbERJfGYoU5IAKYkDaLtxLIK0bPfkH+m4C84VIZPs=";
+    buildTypesAiobotocorePackage "braket" "3.9.0"
+      "sha256-CyVjxsHiEd8rEkVFfDq/hL8S2FhfbsBz0vFogQlscFs=";
 
   types-aiobotocore-budgets =
-    buildTypesAiobotocorePackage "budgets" "3.8.0"
-      "sha256-Bl88eeCxZ7ppR+zeiwsstENGs9EvP+NMCf51CWQk+Fc=";
+    buildTypesAiobotocorePackage "budgets" "3.9.0"
+      "sha256-M53ZhQn3Ybn3khzryoHLd3ZSbzglNnc7TC/A/w/R/pw=";
 
   types-aiobotocore-ce =
-    buildTypesAiobotocorePackage "ce" "3.8.0"
-      "sha256-IHr+2Z/QfkwkjJkBVbbauPud6r2Vh3fZV12+yBhhAiQ=";
+    buildTypesAiobotocorePackage "ce" "3.9.0"
+      "sha256-4S/33v/Vc05i4m34lWSbRbjxSOEnSXzsQhVAD37Hm5M=";
 
   types-aiobotocore-chime =
-    buildTypesAiobotocorePackage "chime" "3.8.0"
-      "sha256-EZMD+N22H0BNTS4hFy1h3jp7CEveu8dqliC+nJIlGkA=";
+    buildTypesAiobotocorePackage "chime" "3.9.0"
+      "sha256-XpN17LxFgi3OzD/vicetpCG3GiVOyTRaZ08vLVLmAdA=";
 
   types-aiobotocore-chime-sdk-identity =
-    buildTypesAiobotocorePackage "chime-sdk-identity" "3.8.0"
-      "sha256-vCLNrVVES+Q290eh7lYMShAb7P/mVSJr1u9Iv02L3TU=";
+    buildTypesAiobotocorePackage "chime-sdk-identity" "3.9.0"
+      "sha256-A7Iq2uwrl6fB9wf2nzO1425VjMHhUnRDNOYmE+g1ZKM=";
 
   types-aiobotocore-chime-sdk-media-pipelines =
-    buildTypesAiobotocorePackage "chime-sdk-media-pipelines" "3.8.0"
-      "sha256-7bIcEkmL4vlCR2FlGWF74xC9QC5W6hOU36QyYFt1Ay0=";
+    buildTypesAiobotocorePackage "chime-sdk-media-pipelines" "3.9.0"
+      "sha256-7RMD74c8q6e+HWqyO08zZG5oaoiuQ9qumiBnHniyvV0=";
 
   types-aiobotocore-chime-sdk-meetings =
-    buildTypesAiobotocorePackage "chime-sdk-meetings" "3.8.0"
-      "sha256-SAG0UTB0Vsx9v/rfg0CzwY/PBrTWXHgorlIZDrcZIIg=";
+    buildTypesAiobotocorePackage "chime-sdk-meetings" "3.9.0"
+      "sha256-D+9Zl2h8ABVt8AIy2mXEXXZTO6o1PA8e+VpYA/Lt4Nw=";
 
   types-aiobotocore-chime-sdk-messaging =
-    buildTypesAiobotocorePackage "chime-sdk-messaging" "3.8.0"
-      "sha256-jflp7G++NfpgUsULhaS8nRG6rz8JF+l3+cSwmYRcEhM=";
+    buildTypesAiobotocorePackage "chime-sdk-messaging" "3.9.0"
+      "sha256-lydhknggsJo92AtYFtjdT+dcOItMgDuu49P/9t1BFnM=";
 
   types-aiobotocore-chime-sdk-voice =
-    buildTypesAiobotocorePackage "chime-sdk-voice" "3.8.0"
-      "sha256-Ebq4NjQ3pAJc9xdDQNMjUwHez4SuisLWWZXfeAFCTyU=";
+    buildTypesAiobotocorePackage "chime-sdk-voice" "3.9.0"
+      "sha256-RkGnAtxNmpkmYWJJT2BsYm1w/PG4lRQ9hU5hLsyzzbw=";
 
   types-aiobotocore-cleanrooms =
-    buildTypesAiobotocorePackage "cleanrooms" "3.8.0"
-      "sha256-5fdOt2izef0LJYiPvbvJrN2SmS1k8vz87V7IH2OvmXE=";
+    buildTypesAiobotocorePackage "cleanrooms" "3.9.0"
+      "sha256-YCU6Dkp5gpXEwJDW+9GvxBSj0bP53kHeoOpzq6Chp1c=";
 
   types-aiobotocore-cloud9 =
-    buildTypesAiobotocorePackage "cloud9" "3.8.0"
-      "sha256-xre7G6hOnqfvrG2ZxggHnyiSL6gbBx+j1BUhbopi160=";
+    buildTypesAiobotocorePackage "cloud9" "3.9.0"
+      "sha256-4bJfxS5HTYS+Ty3P7bYZ+EOVDxEsodV93QDo7bY/ICo=";
 
   types-aiobotocore-cloudcontrol =
-    buildTypesAiobotocorePackage "cloudcontrol" "3.8.0"
-      "sha256-dPFa5NRBNfhAvzLz3wBqUS8qyLarecgC5hw0hNcKQSI=";
+    buildTypesAiobotocorePackage "cloudcontrol" "3.9.0"
+      "sha256-Gofhrbi1R0EKWKXS12yQ3uRtG4hihUKykouqiUzTYXI=";
 
   types-aiobotocore-clouddirectory =
-    buildTypesAiobotocorePackage "clouddirectory" "3.8.0"
-      "sha256-mKB9nl9YNfgM4JmN3JNk3cOcEEiCeE3WjtV/eIzL/S8=";
+    buildTypesAiobotocorePackage "clouddirectory" "3.9.0"
+      "sha256-NKUvs08T3WZiLM5vSUhA2/9Vl7KlkU0bJZme9xBduo0=";
 
   types-aiobotocore-cloudformation =
-    buildTypesAiobotocorePackage "cloudformation" "3.8.0"
-      "sha256-0gmnQvuDAJfF6kZKBnGUJoRQYReIyeGbwE8I9iAHAAA=";
+    buildTypesAiobotocorePackage "cloudformation" "3.9.0"
+      "sha256-qrBP9e3kcjo2Iw1lEnUxFqOcMipKb10e8xs8CvnsbJI=";
 
   types-aiobotocore-cloudfront =
-    buildTypesAiobotocorePackage "cloudfront" "3.8.0"
-      "sha256-dKXo5YgiNDFY+188dmP0Fa4L1UvjvIxSSDg9HTUaNJI=";
+    buildTypesAiobotocorePackage "cloudfront" "3.9.0"
+      "sha256-loYR3kL9tAF55o4Iivlp6Egr1nzoau8Tv26d6zNbXec=";
 
   types-aiobotocore-cloudhsm =
-    buildTypesAiobotocorePackage "cloudhsm" "3.8.0"
-      "sha256-wt/FFwZN+oM6TrW05C8eyWeA8JyzFIItFDFK04q3wi4=";
+    buildTypesAiobotocorePackage "cloudhsm" "3.9.0"
+      "sha256-0G2JvMVAVfaY0hKyl0EIuaOphjIfuBgDdwwbEVnPjfY=";
 
   types-aiobotocore-cloudhsmv2 =
-    buildTypesAiobotocorePackage "cloudhsmv2" "3.8.0"
-      "sha256-+tCUQO9vLV+bj+Sr+A1aQ3YaJXJA2DGSmRmYLwfAVVk=";
+    buildTypesAiobotocorePackage "cloudhsmv2" "3.9.0"
+      "sha256-eajNrkoKHQcOFvTdtBaOPXPqD7qtNP+dS5J3uBFVFec=";
 
   types-aiobotocore-cloudsearch =
-    buildTypesAiobotocorePackage "cloudsearch" "3.8.0"
-      "sha256-2/ECOe2Ksk+pQyxhRYFOnlRmVsO6EHn6DV5qNOZ+aVg=";
+    buildTypesAiobotocorePackage "cloudsearch" "3.9.0"
+      "sha256-2gbpioFLBOFU+E/onySG13dYb11rifqaiW372k1t1cY=";
 
   types-aiobotocore-cloudsearchdomain =
-    buildTypesAiobotocorePackage "cloudsearchdomain" "3.8.0"
-      "sha256-LBPyalrIgcE20yhMgteps29AbIwudI8MxBGw8NMHvas=";
+    buildTypesAiobotocorePackage "cloudsearchdomain" "3.9.0"
+      "sha256-0aA78BaSaoP0geIgvcv003c0uR0MiQrGNhRnD4tI1R4=";
 
   types-aiobotocore-cloudtrail =
-    buildTypesAiobotocorePackage "cloudtrail" "3.8.0"
-      "sha256-hUcBOamdbpqV8F8Ff5NAJHJJa0M2axmaT2KWqc+QsRQ=";
+    buildTypesAiobotocorePackage "cloudtrail" "3.9.0"
+      "sha256-PhKeZX1q76j/zyr4cktBORmVJCPgaXYi3eM4HtI9/nE=";
 
   types-aiobotocore-cloudtrail-data =
-    buildTypesAiobotocorePackage "cloudtrail-data" "3.8.0"
-      "sha256-IADjU2gsNoAcGmzuvCX4+NF5kdZZHqIKdHDvrPCXh0I=";
+    buildTypesAiobotocorePackage "cloudtrail-data" "3.9.0"
+      "sha256-HaV4kNwpBoYyxhjklX1pFyinPLC1l8EZgy3d3HM/N90=";
 
   types-aiobotocore-cloudwatch =
-    buildTypesAiobotocorePackage "cloudwatch" "3.8.0"
-      "sha256-ehZf6MlVBw+kxCenP/Om744Rw4mm+onJMXzzoAtvhdI=";
+    buildTypesAiobotocorePackage "cloudwatch" "3.9.0"
+      "sha256-Gn2nP4hpryntj46uCyKOdj3FcrT0qEKLYSlxlYF0J7I=";
 
   types-aiobotocore-codeartifact =
-    buildTypesAiobotocorePackage "codeartifact" "3.8.0"
-      "sha256-yb/nSWrkXEXhLLRj4bCmeiQb8l5qwrwqUIFu7LP/eWk=";
+    buildTypesAiobotocorePackage "codeartifact" "3.9.0"
+      "sha256-GB7TZI+P6MDlfEX91sQBnfhgPNcBFnRn68lSIdujShc=";
 
   types-aiobotocore-codebuild =
-    buildTypesAiobotocorePackage "codebuild" "3.8.0"
-      "sha256-mN4CzC6FFyYC+p+ao1LAHw5F7jCf8RbCj3KRsKUfmw8=";
+    buildTypesAiobotocorePackage "codebuild" "3.9.0"
+      "sha256-aBmGXRuaXT3UKpjlPEnE61vPyCD4vnvN2S8AQIUFKwk=";
 
   types-aiobotocore-codecatalyst =
-    buildTypesAiobotocorePackage "codecatalyst" "3.8.0"
-      "sha256-hLFSk6fLTBLrhegnnCBhzivcwqQ9RhVZzHRhKfjjVr8=";
+    buildTypesAiobotocorePackage "codecatalyst" "3.9.0"
+      "sha256-yIX7D4hFfZ1Lea9teahI9yt8f7DLpdgfPApqR9nRJDM=";
 
   types-aiobotocore-codecommit =
-    buildTypesAiobotocorePackage "codecommit" "3.8.0"
-      "sha256-i11jMMPBQkN45mJLxh72PGuMmb3OtBjQQ0ewuCGNE+k=";
+    buildTypesAiobotocorePackage "codecommit" "3.9.0"
+      "sha256-AOoWsWofEWDiyJIby4Km7S21RzuhFdHvnflv3Wba4FY=";
 
   types-aiobotocore-codeconnections =
-    buildTypesAiobotocorePackage "codeconnections" "3.8.0"
-      "sha256-TsSV0LPUU6woke73Sj0syPUzb/BzyVzzZnaXGm4rZjc=";
+    buildTypesAiobotocorePackage "codeconnections" "3.9.0"
+      "sha256-4AoRHoTqvJY8y5X6NNWeu0sJFoJ4+VJeHqiIJEWNCEI=";
 
   types-aiobotocore-codedeploy =
-    buildTypesAiobotocorePackage "codedeploy" "3.8.0"
-      "sha256-MLmdTSCswWneBm0MH7qvDIqYhEoOq8IT2NFNca4nji8=";
+    buildTypesAiobotocorePackage "codedeploy" "3.9.0"
+      "sha256-PJ/B0FEd2y+HTIaKgm+o3nJmFl4IaZvaNvT33rCDqUk=";
 
   types-aiobotocore-codeguru-reviewer =
-    buildTypesAiobotocorePackage "codeguru-reviewer" "3.8.0"
-      "sha256-YYbOiHkzKeN9UMPpE/83zJem4oNltxtPKdigQ6VVxiM=";
+    buildTypesAiobotocorePackage "codeguru-reviewer" "3.9.0"
+      "sha256-cbrI3F/w5VsIhlbTjf6fazwLdBSO7EKVXfxf50tQH+o=";
 
   types-aiobotocore-codeguru-security =
-    buildTypesAiobotocorePackage "codeguru-security" "3.8.0"
-      "sha256-0hTfNChzO9uJZKHlZ6gEjM4E7aoD+mG+6m8Lq1rQfJo=";
+    buildTypesAiobotocorePackage "codeguru-security" "3.9.0"
+      "sha256-RNRheQTEweSk427cJh2YYawRIlFzM03zYyrqLXvfkJA=";
 
   types-aiobotocore-codeguruprofiler =
-    buildTypesAiobotocorePackage "codeguruprofiler" "3.8.0"
-      "sha256-FBHhzMtZ12yx1ncyI5LePJ07IBvYK2EZ0Yy+b2o/qK8=";
+    buildTypesAiobotocorePackage "codeguruprofiler" "3.9.0"
+      "sha256-6qZk620M2tMVZst75Ck90EGL8SR1H3sMOhUIxrCiUm8=";
 
   types-aiobotocore-codepipeline =
-    buildTypesAiobotocorePackage "codepipeline" "3.8.0"
-      "sha256-Ws1GWO4i2DuA8R26NjYsnPytmlxWRtWbYu66UfkC6rI=";
+    buildTypesAiobotocorePackage "codepipeline" "3.9.0"
+      "sha256-fDHRL/aFBjrekmlKGpJS6kTExOIIl71/7Mk6FYGhr1Q=";
 
   types-aiobotocore-codestar =
     buildTypesAiobotocorePackage "codestar" "2.13.3"
       "sha256-Z1ewx2RjmxbOQZ7wXaN54PVOuRs6LP3rMpsrVTacwjo=";
 
   types-aiobotocore-codestar-connections =
-    buildTypesAiobotocorePackage "codestar-connections" "3.8.0"
-      "sha256-htS73FiaAdVaUwwTwHDw0f9VXkR7FlSw8fZq484hxjs=";
+    buildTypesAiobotocorePackage "codestar-connections" "3.9.0"
+      "sha256-rNgT2uaRF76bo8zQfU793XtXb2v0nNJtu3ifnQSdCg0=";
 
   types-aiobotocore-codestar-notifications =
-    buildTypesAiobotocorePackage "codestar-notifications" "3.8.0"
-      "sha256-ELWOrPX9l7ivbqX64iNbxu4iKd1NQi3NTq7iNPj4dbA=";
+    buildTypesAiobotocorePackage "codestar-notifications" "3.9.0"
+      "sha256-26etCnVZOQXQzgJZ5VyCyP7tCstZXkE3+qoGVNy+uhk=";
 
   types-aiobotocore-cognito-identity =
-    buildTypesAiobotocorePackage "cognito-identity" "3.8.0"
-      "sha256-i0+EValBs1vLL8GJ0S959upzqXK82oMNHbzmfAjXtY0=";
+    buildTypesAiobotocorePackage "cognito-identity" "3.9.0"
+      "sha256-9XqwWYJ2tVJaR7MrGiT2X9Nc7xIcj5VM+9JqTk/tyTs=";
 
   types-aiobotocore-cognito-idp =
-    buildTypesAiobotocorePackage "cognito-idp" "3.8.0"
-      "sha256-8vSK/0AKwTWW4NsRj22SGt8Lgc5F8vJ9QsDEem37l2M=";
+    buildTypesAiobotocorePackage "cognito-idp" "3.9.0"
+      "sha256-2CHWrdiWO8eai8LG+Dl6AW26A0zxUupVe/7c1Fp2LmA=";
 
   types-aiobotocore-cognito-sync =
-    buildTypesAiobotocorePackage "cognito-sync" "3.8.0"
-      "sha256-D+FwTGi4LxKj1L794Hx/JLyMQrTMjjcff5okupsCwto=";
+    buildTypesAiobotocorePackage "cognito-sync" "3.9.0"
+      "sha256-zXr5PrKKCInma692cIFToKsrKNPerOlFE3rTBUFeYX0=";
 
   types-aiobotocore-comprehend =
-    buildTypesAiobotocorePackage "comprehend" "3.8.0"
-      "sha256-sbG/xtIfiXzx7+rxhziFkJxXpsudWqRzOx9H2sUO2dI=";
+    buildTypesAiobotocorePackage "comprehend" "3.9.0"
+      "sha256-RooE1CsMD7LcIdT5tQ05tYIzEwLnYHhq6bJ10ljZu7Q=";
 
   types-aiobotocore-comprehendmedical =
-    buildTypesAiobotocorePackage "comprehendmedical" "3.8.0"
-      "sha256-gFUauGsdVBYOulj+fcdjca5dsB10fZgHSR4Lu8jPimw=";
+    buildTypesAiobotocorePackage "comprehendmedical" "3.9.0"
+      "sha256-zWnLiZPTY0vTNrd6YfL8NZd7YGFiyk0DCPj0ciQcAxY=";
 
   types-aiobotocore-compute-optimizer =
-    buildTypesAiobotocorePackage "compute-optimizer" "3.8.0"
-      "sha256-kcWOiyoGrB1UNWWuV7VpEt5kKeEArEs4PoGe23t/bK8=";
+    buildTypesAiobotocorePackage "compute-optimizer" "3.9.0"
+      "sha256-9pnAIEhWYoZ8w+IA7mLsInoDygNRbUTUPpwrXE++WOc=";
 
   types-aiobotocore-config =
-    buildTypesAiobotocorePackage "config" "3.8.0"
-      "sha256-lRWxNvIQCcmjR/tmLVvkxYnwfgCfHoz2EYVRahm8AG0=";
+    buildTypesAiobotocorePackage "config" "3.9.0"
+      "sha256-aW/DmC05qsPnHJEtCKM/uHJfhXdeYmsrLJ7VVGSw3Iw=";
 
   types-aiobotocore-connect =
-    buildTypesAiobotocorePackage "connect" "3.8.0"
-      "sha256-BKgWqSV43o37UzPsRKnPj6RxE6E/4ePkRiAGqHHlXPI=";
+    buildTypesAiobotocorePackage "connect" "3.9.0"
+      "sha256-ltHwIktrZD2aNitkOjVVO5ODI0hGXwZkW9QiYQ8GY28=";
 
   types-aiobotocore-connect-contact-lens =
-    buildTypesAiobotocorePackage "connect-contact-lens" "3.8.0"
-      "sha256-FpI7drHdOFwgXibCtz3ixnObCisLqHSN3BeT4jei+eo=";
+    buildTypesAiobotocorePackage "connect-contact-lens" "3.9.0"
+      "sha256-BiiPALjY9fNzfoXdvjEMgma/itzR2Y2u+xkJdjC31fU=";
 
   types-aiobotocore-connectcampaigns =
-    buildTypesAiobotocorePackage "connectcampaigns" "3.8.0"
-      "sha256-V31ZItoG2qkiW9KxAxCUPlAqV+nJ3QrLK/v/mS+kom0=";
+    buildTypesAiobotocorePackage "connectcampaigns" "3.9.0"
+      "sha256-Lp5nWVhrplJ+9F7lL0aME24gl5aiSrFAYjoknImKzhc=";
 
   types-aiobotocore-connectcases =
-    buildTypesAiobotocorePackage "connectcases" "3.8.0"
-      "sha256-NF54r4IfJX7NvetA3P/52Sq9sA31VrW1KpVE7ATgGTc=";
+    buildTypesAiobotocorePackage "connectcases" "3.9.0"
+      "sha256-D9Sx40YL+cwMCbu1SodfnND+tOzSFZrB4SlTChDYykw=";
 
   types-aiobotocore-connectparticipant =
-    buildTypesAiobotocorePackage "connectparticipant" "3.8.0"
-      "sha256-One3YHAosNYL2Ln7jPNrSQX3mgxVhqq4oFFOCU/+l4A=";
+    buildTypesAiobotocorePackage "connectparticipant" "3.9.0"
+      "sha256-2vJKirnI2uXuggPDW2kKuQdbhbOrj+JveLmUu5nVWmw=";
 
   types-aiobotocore-controltower =
-    buildTypesAiobotocorePackage "controltower" "3.8.0"
-      "sha256-Xt4XK77VyC43S42BHwLv5MKgF7CZbnWEuW9xCyWK3ow=";
+    buildTypesAiobotocorePackage "controltower" "3.9.0"
+      "sha256-/U+o+Pqj6J9V2HLhd5OeutAQyoGSU0i0VMjH6tPaD9E=";
 
   types-aiobotocore-cur =
-    buildTypesAiobotocorePackage "cur" "3.8.0"
-      "sha256-RK+XyXCF+IscV7cj2ZG6j8LcDMTlEd/PevawvhFiZWE=";
+    buildTypesAiobotocorePackage "cur" "3.9.0"
+      "sha256-fk20LbWiOicEwcbGAtgZXyDOOFF5HUGlcaT/jK7gwKg=";
 
   types-aiobotocore-customer-profiles =
-    buildTypesAiobotocorePackage "customer-profiles" "3.8.0"
-      "sha256-gjhhJoN2VBlacfkKnkWMAs48k8C4qOnKwEy5+o/LL8A=";
+    buildTypesAiobotocorePackage "customer-profiles" "3.9.0"
+      "sha256-7lYgapnIOzrHsH1h1R5llLnXKD8RlELDeuz3lw/FIR8=";
 
   types-aiobotocore-databrew =
-    buildTypesAiobotocorePackage "databrew" "3.8.0"
-      "sha256-BNPg4NNriaJTAxfOlLp0JLl5LXQId3HFTsVfjFjA1HY=";
+    buildTypesAiobotocorePackage "databrew" "3.9.0"
+      "sha256-D48Iz/NwsSLMy0INgcp19uQUE1IMIy3nmEyq0mznbso=";
 
   types-aiobotocore-dataexchange =
-    buildTypesAiobotocorePackage "dataexchange" "3.8.0"
-      "sha256-8Axab+DTO46eOwzZ0tX4uDIlmOAcgneBiCRGViSpOcM=";
+    buildTypesAiobotocorePackage "dataexchange" "3.9.0"
+      "sha256-kS3ts9NLzwD4ScSVzFQhUyL7CkzIBcNsE1PbopHUrLs=";
 
   types-aiobotocore-datapipeline =
-    buildTypesAiobotocorePackage "datapipeline" "3.8.0"
-      "sha256-PYrHvxfRpnshmF1GVBcQcDzITbkFrsP4ccq1Y9zOP4g=";
+    buildTypesAiobotocorePackage "datapipeline" "3.9.0"
+      "sha256-Y38cyaE4YK9fOajJcggeUE6jjufXbc0sabz3aWyqNIE=";
 
   types-aiobotocore-datasync =
-    buildTypesAiobotocorePackage "datasync" "3.8.0"
-      "sha256-ywMpQzeC2otle0bztlNldRS/uROHFxL0nYpNBuQO1eE=";
+    buildTypesAiobotocorePackage "datasync" "3.9.0"
+      "sha256-msI8qXnDs1ayFuRAf+HDyX88G+0mQbrENBxhndSELOM=";
 
   types-aiobotocore-dax =
-    buildTypesAiobotocorePackage "dax" "3.8.0"
-      "sha256-38GauiqA/jkdF0qNIZbp7b4irP9Ia9g51RZgtdhHF8I=";
+    buildTypesAiobotocorePackage "dax" "3.9.0"
+      "sha256-RyW494BD2gsvHiWheQ+UxYp/R9YNVLmKsL7wwl2Lexo=";
 
   types-aiobotocore-detective =
-    buildTypesAiobotocorePackage "detective" "3.8.0"
-      "sha256-wTPXcSi5yEZglllrifVQikwynjE9L4Kj+KpQtfK2pcY=";
+    buildTypesAiobotocorePackage "detective" "3.9.0"
+      "sha256-UCtNZZTGFhpFNqnK5scCCFtmV0rqIMwEtOoC1Bwa78A=";
 
   types-aiobotocore-devicefarm =
-    buildTypesAiobotocorePackage "devicefarm" "3.8.0"
-      "sha256-XM8FkpGVemA10/9hHdx2fCNg5b6WgvoYIgSUsTvSV/k=";
+    buildTypesAiobotocorePackage "devicefarm" "3.9.0"
+      "sha256-nVv0imSlBHfJ/fvG1FDGzhAx9/e4231YqaLfAhvQkGY=";
 
   types-aiobotocore-devops-guru =
-    buildTypesAiobotocorePackage "devops-guru" "3.8.0"
-      "sha256-wV9YpEqlAOjU9rICDt37ZkcKa0ZNG3tekJY4kTmhJPI=";
+    buildTypesAiobotocorePackage "devops-guru" "3.9.0"
+      "sha256-18b4v55qRDlk2skPHhzRoYL7tp+cW/IMVf/nY7LmKhc=";
 
   types-aiobotocore-directconnect =
-    buildTypesAiobotocorePackage "directconnect" "3.8.0"
-      "sha256-b6SmCzR9HmA/rR8xduAlmNdOOct5nV4WeSgRid10Yms=";
+    buildTypesAiobotocorePackage "directconnect" "3.9.0"
+      "sha256-xND/8Ft/fbQ/B6SmHN4aO7E3TuAgeNvghzzrviz9ITc=";
 
   types-aiobotocore-discovery =
-    buildTypesAiobotocorePackage "discovery" "3.8.0"
-      "sha256-7o/nzYUCFOwZLLcVSJNPbqrH1KZyVK8Jg2/Zl+mh2Xs=";
+    buildTypesAiobotocorePackage "discovery" "3.9.0"
+      "sha256-Gxw6giv4SOGInJ/fxnELl2oEND7MBZ/SN18a8zfRjL0=";
 
   types-aiobotocore-dlm =
-    buildTypesAiobotocorePackage "dlm" "3.8.0"
-      "sha256-ydR9t3gXKxL/uqe+vW+zcQejApzPDRc24HnZ/KrzL2U=";
+    buildTypesAiobotocorePackage "dlm" "3.9.0"
+      "sha256-y4s21xgGTIqEO39kkoTwOLD6Rcr8ur3hMQvvpgiPd8I=";
 
   types-aiobotocore-dms =
-    buildTypesAiobotocorePackage "dms" "3.8.0"
-      "sha256-JCxfsR0UzHXOsrBi++J5VwDh1uYyDUIQtYo+bAmL19U=";
+    buildTypesAiobotocorePackage "dms" "3.9.0"
+      "sha256-vHvEfDDWKRgb5502Wnt0S3YHpS2viCUazXgCqu35juM=";
 
   types-aiobotocore-docdb =
-    buildTypesAiobotocorePackage "docdb" "3.8.0"
-      "sha256-XRVkHT5Gp9s003zFvMc8RsCnaZpyNbva5fS2qAfx1xM=";
+    buildTypesAiobotocorePackage "docdb" "3.9.0"
+      "sha256-kH7u3UMqICXeDCmz1Ngo2CyKtlSzQrWWAnYC21WXpA4=";
 
   types-aiobotocore-docdb-elastic =
-    buildTypesAiobotocorePackage "docdb-elastic" "3.8.0"
-      "sha256-NJEHWLRVZJFoxZPIUIvQSioIrInbXE0qAclTy5tnHC8=";
+    buildTypesAiobotocorePackage "docdb-elastic" "3.9.0"
+      "sha256-8QETkqqZSxoe+OV76mIH8sStLUn4TkhUoJ4NeNM54Zs=";
 
   types-aiobotocore-drs =
-    buildTypesAiobotocorePackage "drs" "3.8.0"
-      "sha256-+RsaaqXJLhHeVfTW6HO6+bSW0vGbC40G+q+U9Jcigzs=";
+    buildTypesAiobotocorePackage "drs" "3.9.0"
+      "sha256-MVkb9tJ+3GP3P3UeOl41CDBUyLNZjDwFZY6lZEixagU=";
 
   types-aiobotocore-ds =
-    buildTypesAiobotocorePackage "ds" "3.8.0"
-      "sha256-o+9kCeqw2hQX9Fp322ibvtzCpqTQkMe/iHktuPdAITg=";
+    buildTypesAiobotocorePackage "ds" "3.9.0"
+      "sha256-2kIhHM7wdW44rmPj4s8QGGXlHTUj+WbAy3osnRZInSM=";
 
   types-aiobotocore-dynamodb =
-    buildTypesAiobotocorePackage "dynamodb" "3.8.0"
-      "sha256-+cmwzj8WDPvK5cXPuGesyZ669NC7sWOZtW5b0tlJWp0=";
+    buildTypesAiobotocorePackage "dynamodb" "3.9.0"
+      "sha256-aALTKfgG32ve8ljTFbF80J4U5t2ZEB2uML5sU48cqhc=";
 
   types-aiobotocore-dynamodbstreams =
-    buildTypesAiobotocorePackage "dynamodbstreams" "3.8.0"
-      "sha256-2cJ8pt2KIO3VA3gCMmSkiYNRHIRfW0DE/Yzm9DAnCgY=";
+    buildTypesAiobotocorePackage "dynamodbstreams" "3.9.0"
+      "sha256-RNDfgnXuOOepGuVso98CCdI+d9vYDk0hKUBDGd9f+bM=";
 
   types-aiobotocore-ebs =
-    buildTypesAiobotocorePackage "ebs" "3.8.0"
-      "sha256-Lgmegzqab9m5b9Rl/KRSUp3eaqatWDXfU3MGP4K4uCU=";
+    buildTypesAiobotocorePackage "ebs" "3.9.0"
+      "sha256-myUROkbHdvQEZvWC/y3A+GIs4PMGKvzoz68jav0Gl9c=";
 
   types-aiobotocore-ec2 =
-    buildTypesAiobotocorePackage "ec2" "3.8.0"
-      "sha256-zc5u5Ox5sKOYnNsCliBOhww30/0p1kahUKKY7I6ZJLU=";
+    buildTypesAiobotocorePackage "ec2" "3.9.0"
+      "sha256-6awN5pf5Aw3P6yzktjoW+hiWNPH6GPOq+3rrqOa3QX0=";
 
   types-aiobotocore-ec2-instance-connect =
-    buildTypesAiobotocorePackage "ec2-instance-connect" "3.8.0"
-      "sha256-w3IHGfGskQlZ0n8EkfVmAQtEyQq3QL8Qy+wqa7GWYHs=";
+    buildTypesAiobotocorePackage "ec2-instance-connect" "3.9.0"
+      "sha256-IMyAnVVWUBTAMXWKPfpveopYpCrtn93m2Ffp+p3+euY=";
 
   types-aiobotocore-ecr =
-    buildTypesAiobotocorePackage "ecr" "3.8.0"
-      "sha256-r9pHu6rYiFNSAZWojxeMdwJPoom4fc7rgdt2GeBF0DA=";
+    buildTypesAiobotocorePackage "ecr" "3.9.0"
+      "sha256-74g3Bn4hw6n2leDpw8ad8G4iHcMGQXcHcFnFqdVFyto=";
 
   types-aiobotocore-ecr-public =
-    buildTypesAiobotocorePackage "ecr-public" "3.8.0"
-      "sha256-42jY5XnuBSHn+UodqFTDsO2ISXW3JktJ7x6Ezk+RHUQ=";
+    buildTypesAiobotocorePackage "ecr-public" "3.9.0"
+      "sha256-WUnSvy3Vz+6KsixV+gFp3S+69bDK8m9uDs208CgACdo=";
 
   types-aiobotocore-ecs =
-    buildTypesAiobotocorePackage "ecs" "3.8.0"
-      "sha256-eDU86sBPeGsMJEVpxLSiWQmXK5JbRDPO6JYO71EFo/U=";
+    buildTypesAiobotocorePackage "ecs" "3.9.0"
+      "sha256-Vbky8guVQ2y/x1YwfBPMsL9mp/J7sxtMNBjFmKRXS+Y=";
 
   types-aiobotocore-efs =
-    buildTypesAiobotocorePackage "efs" "3.8.0"
-      "sha256-KaMzaT9BdazP7pgLA8kAMfePGvJU0BSknsTt4waOwHw=";
+    buildTypesAiobotocorePackage "efs" "3.9.0"
+      "sha256-yvrG3LS2jgEB8oIm9Heq1mnOR3XBqnDPeLy7V1vnQ5Q=";
 
   types-aiobotocore-eks =
-    buildTypesAiobotocorePackage "eks" "3.8.0"
-      "sha256-LLwQGeiDeXTt+nFxLym/ujB0u4LkDv4CCW8C02QGsFQ=";
+    buildTypesAiobotocorePackage "eks" "3.9.0"
+      "sha256-1fQA/22xGpSxm8jOSNBV2mhnWajag8UxOi2OV4NQc9Q=";
 
   types-aiobotocore-elastic-inference =
     buildTypesAiobotocorePackage "elastic-inference" "2.20.0"
       "sha256-jFSY7JBVjDQi6dCqlX2LG7jxpSKfILv3XWbYidvtGos=";
 
   types-aiobotocore-elasticache =
-    buildTypesAiobotocorePackage "elasticache" "3.8.0"
-      "sha256-CryIrBCFAhNlp39y7IXvwKoCFrrKcAU3e0Jgkcbhc0o=";
+    buildTypesAiobotocorePackage "elasticache" "3.9.0"
+      "sha256-V2nddM/Cs+s9Hx/g3pERAXO3zCOU4B8j9PSDJlptotk=";
 
   types-aiobotocore-elasticbeanstalk =
-    buildTypesAiobotocorePackage "elasticbeanstalk" "3.8.0"
-      "sha256-WKG93cB2ROmTaGbESLmg1PXb3nis4xElhx/LMZdhdaA=";
+    buildTypesAiobotocorePackage "elasticbeanstalk" "3.9.0"
+      "sha256-yfoOTS7tylyDELn7juKcJlhwKsEPM0Kaw3yDOk0+cFo=";
 
   types-aiobotocore-elastictranscoder =
     buildTypesAiobotocorePackage "elastictranscoder" "2.25.2"
       "sha256-5t214U60d2kSf8bmUiEkj4OMFf3+SbNRGqLif1Rj28E=";
 
   types-aiobotocore-elb =
-    buildTypesAiobotocorePackage "elb" "3.8.0"
-      "sha256-Zt+xUzP1Al2GpIcx+m7+VoV4QtySRX3DkNKzEZ6/6/I=";
+    buildTypesAiobotocorePackage "elb" "3.9.0"
+      "sha256-MzDmw2U3QiHQqBmqTDdjesHL09ES4G8c00qlnU8azmI=";
 
   types-aiobotocore-elbv2 =
-    buildTypesAiobotocorePackage "elbv2" "3.8.0"
-      "sha256-ct02QamX9dpPWJw3tYa9C++DBakMO7JysfXfrvD+lK8=";
+    buildTypesAiobotocorePackage "elbv2" "3.9.0"
+      "sha256-mQcnV1leD1+iVch44Am97U9y8Zt1aytblLtq+ai/6HE=";
 
   types-aiobotocore-emr =
-    buildTypesAiobotocorePackage "emr" "3.8.0"
-      "sha256-hr3Ul+sIaOdRdugw28qp2R90jFJLW2FnPR/bAUbefeM=";
+    buildTypesAiobotocorePackage "emr" "3.9.0"
+      "sha256-7GKll1M9f9BO2i/SgJQl+nBI5KBY1Rq7p9+yhSs2XlE=";
 
   types-aiobotocore-emr-containers =
-    buildTypesAiobotocorePackage "emr-containers" "3.8.0"
-      "sha256-FSN6co2PwGJxC5WHqfx2ranXnaVZtGt6fg6YP5vAi3Q=";
+    buildTypesAiobotocorePackage "emr-containers" "3.9.0"
+      "sha256-1jEkpoccpe5egKFuPgCkO8e90q7wIHCwYHrSuqfwLIY=";
 
   types-aiobotocore-emr-serverless =
-    buildTypesAiobotocorePackage "emr-serverless" "3.8.0"
-      "sha256-X6i7+USRKti8g8YAVHbTkesVfcnsrOSWMsKpDAKkzas=";
+    buildTypesAiobotocorePackage "emr-serverless" "3.9.0"
+      "sha256-1YJOadDvyvxs3ltJyEJvHmYafBqD76ze56l4Za8pN+8=";
 
   types-aiobotocore-entityresolution =
-    buildTypesAiobotocorePackage "entityresolution" "3.8.0"
-      "sha256-cvzfe0KJaoiyC99BYtIiNaWWMXzZhX4NM8r0Z7eenOk=";
+    buildTypesAiobotocorePackage "entityresolution" "3.9.0"
+      "sha256-1W3aZEvoVtig00KvQWMUK8NH0eulu1OqhDYwrnmaZpw=";
 
   types-aiobotocore-es =
-    buildTypesAiobotocorePackage "es" "3.8.0"
-      "sha256-RIt8f2lS3LqaYyDV8RQ///+Fx2W7KCpUAMbTJiFYLjU=";
+    buildTypesAiobotocorePackage "es" "3.9.0"
+      "sha256-FS6AJ4LG4PHqy3jS9QApJay1Loek7FElnxH11ayTzIU=";
 
   types-aiobotocore-events =
-    buildTypesAiobotocorePackage "events" "3.8.0"
-      "sha256-obYBY711W2MWWLCbSmTJu2FxzvoHzTrQnKIV9PMKySc=";
+    buildTypesAiobotocorePackage "events" "3.9.0"
+      "sha256-O9ncUz2L6B/0LKcLI+dL82o06h/9jLQ4V121dX36DuQ=";
 
   types-aiobotocore-evidently =
     buildTypesAiobotocorePackage "evidently" "3.1.1"
       "sha256-g+XQEgqqZul8kOg0kstdYMvw2tu6zhC9GZGgs7WH3Mo=";
 
   types-aiobotocore-finspace =
-    buildTypesAiobotocorePackage "finspace" "3.8.0"
-      "sha256-SvlqVx4Bh/V62y94lcpm5xJPT98iXK4HU2xZCNRhw64=";
+    buildTypesAiobotocorePackage "finspace" "3.9.0"
+      "sha256-dpdEOVQaTBsbAZfi7JMekzchm4TRj8k/obDA+la5LHk=";
 
   types-aiobotocore-finspace-data =
-    buildTypesAiobotocorePackage "finspace-data" "3.8.0"
-      "sha256-q3JceBhmJlC7B3dRMy2dLgVOxReobx/C3jNHYhHGeHU=";
+    buildTypesAiobotocorePackage "finspace-data" "3.9.0"
+      "sha256-tS0AJgQWC3vJRpGdYDI+m2GcfL+DMGyrtsJrtaBbC+0=";
 
   types-aiobotocore-firehose =
-    buildTypesAiobotocorePackage "firehose" "3.8.0"
-      "sha256-rqs6/KcAqxsUBYZoqK4gGcbVSB5uPUPK5LF5G3jKcnI=";
+    buildTypesAiobotocorePackage "firehose" "3.9.0"
+      "sha256-eAMurPOJLRwT7TA/v2Tf6kUluN9gYRS5yIa7p2ONB38=";
 
   types-aiobotocore-fis =
-    buildTypesAiobotocorePackage "fis" "3.8.0"
-      "sha256-1M+QVMXmGcBzo8EtZcrfS65UgdE3fB4/0JHxo0paZT0=";
+    buildTypesAiobotocorePackage "fis" "3.9.0"
+      "sha256-aUgMxlOUQ3e8UktpEy9Sw4v/0/FedEhARDVf68oScgA=";
 
   types-aiobotocore-fms =
-    buildTypesAiobotocorePackage "fms" "3.8.0"
-      "sha256-Yp9+eL59DX9To5W3DYPA/KAyeLTVPYj+u7XSq1p8xzU=";
+    buildTypesAiobotocorePackage "fms" "3.9.0"
+      "sha256-RpwOFlqGO2MG+dA6vjVX+WTiJ5BTR4vAnzIK0naQdGA=";
 
   types-aiobotocore-forecast =
-    buildTypesAiobotocorePackage "forecast" "3.8.0"
-      "sha256-x2LMfvIuPgte+Daas5l17wLutMsV4Q/6o6+MHrluMnI=";
+    buildTypesAiobotocorePackage "forecast" "3.9.0"
+      "sha256-iCMMO03/X2tK9eAHdbUE1A0Dpop0ROSV+ZwrOMXm7xo=";
 
   types-aiobotocore-forecastquery =
-    buildTypesAiobotocorePackage "forecastquery" "3.8.0"
-      "sha256-yH/6qS+AgIGa3nDNAUU1NbM2Xlg4ruaFgDSCGGoU8wY=";
+    buildTypesAiobotocorePackage "forecastquery" "3.9.0"
+      "sha256-Vo0YLe6eEmnRXlUL4A/fuKrYvbhWkyYP/AVPLwxQ/Jw=";
 
   types-aiobotocore-frauddetector =
-    buildTypesAiobotocorePackage "frauddetector" "3.8.0"
-      "sha256-JP/iKnjMMKqhtDRdajUH1lhF+NKFfXffLmY+wqq2JFI=";
+    buildTypesAiobotocorePackage "frauddetector" "3.9.0"
+      "sha256-FNkE2/daZGgiudsaE+kPnxCV7pzcbemwAA7wmY1EIEQ=";
 
   types-aiobotocore-freetier =
-    buildTypesAiobotocorePackage "freetier" "3.8.0"
-      "sha256-rNwzvkTlxF2A2FWP3Jn33ncvkkd4Lfd9F4vU5oD1Ivc=";
+    buildTypesAiobotocorePackage "freetier" "3.9.0"
+      "sha256-Hhv+Aq+JSwcw23Dk1H0NQ6GbtxLbjOHmSrZRv/pwI9M=";
 
   types-aiobotocore-fsx =
-    buildTypesAiobotocorePackage "fsx" "3.8.0"
-      "sha256-C5cbXS343/b+nOsGICmi7bVnDYQPDmqtIuFX1ZWxwes=";
+    buildTypesAiobotocorePackage "fsx" "3.9.0"
+      "sha256-vnrIy+0usKKxJMJKB12gOyDpOw3PTK0CvWY/PgBdh64=";
 
   types-aiobotocore-gamelift =
-    buildTypesAiobotocorePackage "gamelift" "3.8.0"
-      "sha256-ucITXuJN9iJp/jpqC+IjCJCAXgC6SpQSr9Z3ZWZ/i/s=";
+    buildTypesAiobotocorePackage "gamelift" "3.9.0"
+      "sha256-MaHrHthJJgpIg3aw9kBQJmcgndTbf1rN27XqnxY0OG4=";
 
   types-aiobotocore-gamesparks =
     buildTypesAiobotocorePackage "gamesparks" "2.7.0"
       "sha256-oVbKtuLMPpCQcZYx/cH1Dqjv/t6/uXsveflfFVqfN+8=";
 
   types-aiobotocore-glacier =
-    buildTypesAiobotocorePackage "glacier" "3.8.0"
-      "sha256-MK/Li3TBbr/4ZzaWDBoSv1VaeqQubTvFkQb69niPLDY=";
+    buildTypesAiobotocorePackage "glacier" "3.9.0"
+      "sha256-hEABC8hRzvzvLzbM427Hc1FtAuLMcLJlEIHlQ7zmCK4=";
 
   types-aiobotocore-globalaccelerator =
-    buildTypesAiobotocorePackage "globalaccelerator" "3.8.0"
-      "sha256-LRl5pvM93obsygIMLZindo2RJCcuSerfSYg21xZLLpw=";
+    buildTypesAiobotocorePackage "globalaccelerator" "3.9.0"
+      "sha256-T+7BNdAv7V5wt+kxJi2bHpbqoszjx4gBj6duZnv+cRI=";
 
   types-aiobotocore-glue =
-    buildTypesAiobotocorePackage "glue" "3.8.0"
-      "sha256-oSLmD2Q1ehanGR0e/PkRg5JDq4Tea5QrlZ6E5o+4W84=";
+    buildTypesAiobotocorePackage "glue" "3.9.0"
+      "sha256-hTnkuSmzQUFbtcsYxjmx0hT/ODx3+mXE3ldFnqZlans=";
 
   types-aiobotocore-grafana =
-    buildTypesAiobotocorePackage "grafana" "3.8.0"
-      "sha256-baEwgysFIZ0sqLs8Ce1lCYlwWdHjoW1YcfULyd0LDr4=";
+    buildTypesAiobotocorePackage "grafana" "3.9.0"
+      "sha256-OPr/p5fDjLem83IkkDneXQBdl7wsBMxvRdCy4bYd/e4=";
 
   types-aiobotocore-greengrass =
-    buildTypesAiobotocorePackage "greengrass" "3.8.0"
-      "sha256-PYy8Hq5GLsTw0fU7RBOrAxSYUD4LVOtiuyhu8vuoWLo=";
+    buildTypesAiobotocorePackage "greengrass" "3.9.0"
+      "sha256-xqz0k61h/0GZWbK27qkrje55cRdCVE7BXDjWkGFdx6o=";
 
   types-aiobotocore-greengrassv2 =
-    buildTypesAiobotocorePackage "greengrassv2" "3.8.0"
-      "sha256-nw84dUammVctscSvCALbHfeH+AoZTnPOWfm7EJVED3s=";
+    buildTypesAiobotocorePackage "greengrassv2" "3.9.0"
+      "sha256-3cpC4azBtfDekqPCDIGuKmfGT8v32g0JuXnhrAfb9l8=";
 
   types-aiobotocore-groundstation =
-    buildTypesAiobotocorePackage "groundstation" "3.8.0"
-      "sha256-zWSsSCpQHSM+kP02pzWHirNI6+3Vdqbw/y+svgvVpuM=";
+    buildTypesAiobotocorePackage "groundstation" "3.9.0"
+      "sha256-MVQM6fJGguaxHvkxHpo/0SavQlgZyY3Bc6VLIHZ5JRE=";
 
   types-aiobotocore-guardduty =
-    buildTypesAiobotocorePackage "guardduty" "3.8.0"
-      "sha256-0QEK6HAVWTSQ1vCpW/bz+lPiZPQqu/0EE0srx9tlkcQ=";
+    buildTypesAiobotocorePackage "guardduty" "3.9.0"
+      "sha256-m6wF9oGFeKw3Ee1goF+Qa9QcxYRNY7KmGyDk3L9BZjI=";
 
   types-aiobotocore-health =
-    buildTypesAiobotocorePackage "health" "3.8.0"
-      "sha256-FmCc4A9dfpQhbzFyH5x6MDqLTsE7dsqD2sxDpKBL9L4=";
+    buildTypesAiobotocorePackage "health" "3.9.0"
+      "sha256-2KuJt+GXMUglP7DxPJhkgEB3EBHOIbkoMtH9wwxCIGk=";
 
   types-aiobotocore-healthlake =
-    buildTypesAiobotocorePackage "healthlake" "3.8.0"
-      "sha256-sGFP3win2/3htNlBhIO0FPqBkFFAxwKYFTX7tOiHVBM=";
+    buildTypesAiobotocorePackage "healthlake" "3.9.0"
+      "sha256-e+VEjiolrlmUqA6ljkSzjtYoeWYxkGYYlq6WCboo5oI=";
 
   types-aiobotocore-honeycode =
     buildTypesAiobotocorePackage "honeycode" "2.13.0"
       "sha256-DeeheoQeFEcDH21DSNs2kSR1rjnPLtTgz0yNCFnE+Io=";
 
   types-aiobotocore-iam =
-    buildTypesAiobotocorePackage "iam" "3.8.0"
-      "sha256-veDFYKpW1pMd3fyIIeW5k5OhWL466PVPJ7uuNGMe91Q=";
+    buildTypesAiobotocorePackage "iam" "3.9.0"
+      "sha256-7yXQEyDvYCrURlIvPUe+NR96G41QvWn+Ql07IeT0Fm0=";
 
   types-aiobotocore-identitystore =
-    buildTypesAiobotocorePackage "identitystore" "3.8.0"
-      "sha256-iq7n5X39eAEYifr2KPbYJhsbVlmuGtVy/jeb8lYCITc=";
+    buildTypesAiobotocorePackage "identitystore" "3.9.0"
+      "sha256-BvEDMKQrfL7cQCFeV2Wv3Q8MOwdgXxC16vCGysyznJY=";
 
   types-aiobotocore-imagebuilder =
-    buildTypesAiobotocorePackage "imagebuilder" "3.8.0"
-      "sha256-NtuXmbMBgOLF/S3bn1w4aaaSEcvvb/rMCoUWBmRTOE0=";
+    buildTypesAiobotocorePackage "imagebuilder" "3.9.0"
+      "sha256-aOAzaLaIX7d/7+OUb45mB+83Owht/DQVvkLEzIeGpG8=";
 
   types-aiobotocore-importexport =
-    buildTypesAiobotocorePackage "importexport" "3.8.0"
-      "sha256-MhtjS56BNhfyA5eLmbFXcvNnp5mzZ5JBG7dHeSRq9rI=";
+    buildTypesAiobotocorePackage "importexport" "3.9.0"
+      "sha256-xBEQMDNMxPCoiposjxfHH7bdXO3e12YHAPY7t1UKuYI=";
 
   types-aiobotocore-inspector =
-    buildTypesAiobotocorePackage "inspector" "3.8.0"
-      "sha256-1LrGSpNbjQakyFykV4VLYuZb3aQ9vxIfTJCwjvIwuTg=";
+    buildTypesAiobotocorePackage "inspector" "3.9.0"
+      "sha256-WkzgYdAvyUeItxY1Q3NRh7QcAqkxBBAZh/daZkatm/g=";
 
   types-aiobotocore-inspector2 =
-    buildTypesAiobotocorePackage "inspector2" "3.8.0"
-      "sha256-FCPwQNnVpGpsEvrWzWvu55/SX3Ik+NgRqbzIR6Vi6pw=";
+    buildTypesAiobotocorePackage "inspector2" "3.9.0"
+      "sha256-adm1zSrC1oz2knWwTZs9UVtaivrWhjCVvzi5ZT7sBC0=";
 
   types-aiobotocore-internetmonitor =
-    buildTypesAiobotocorePackage "internetmonitor" "3.8.0"
-      "sha256-3krMjI51J3HQJJUc0mMQn0bPnDsTGKT4SbSBRhYWc3A=";
+    buildTypesAiobotocorePackage "internetmonitor" "3.9.0"
+      "sha256-9RcAmkf0Qde9cLGWryEyAsCSZnpLPYkXAhsZEALkfoQ=";
 
   types-aiobotocore-iot =
-    buildTypesAiobotocorePackage "iot" "3.8.0"
-      "sha256-ZwKbtDQDiOdlIBqS2ethhQIb/pS7PA6l1F02XTLxWw4=";
+    buildTypesAiobotocorePackage "iot" "3.9.0"
+      "sha256-Tj2j7ZVVTLfUDCoDcGYrjmN1+6W8xDoZzPzK04pRbUY=";
 
   types-aiobotocore-iot-data =
-    buildTypesAiobotocorePackage "iot-data" "3.8.0"
-      "sha256-ht3z9xaUzfshstcNk/ZcIiY7CeXK51VwbuQwj2LLRsA=";
+    buildTypesAiobotocorePackage "iot-data" "3.9.0"
+      "sha256-MsxN61uocwQRUlvE8abR4JjfvldIfiqJK0D3ANSf69c=";
 
   types-aiobotocore-iot-jobs-data =
-    buildTypesAiobotocorePackage "iot-jobs-data" "3.8.0"
-      "sha256-SDg4GdttXOGqcw0z2PRZLDmFZ0QkR80JAjzkmXXX+ds=";
+    buildTypesAiobotocorePackage "iot-jobs-data" "3.9.0"
+      "sha256-ySeBz7/qGC3mhimp70knzF3YrDpYdYnsF7a7jqJD3RM=";
 
   types-aiobotocore-iot-roborunner =
     buildTypesAiobotocorePackage "iot-roborunner" "2.12.2"
@@ -700,8 +700,8 @@ in
       "sha256-Yf1vvasgtUxFiEfSrlPq0Q2yhbAOGyRATzid+qYjlj8=";
 
   types-aiobotocore-iotdeviceadvisor =
-    buildTypesAiobotocorePackage "iotdeviceadvisor" "3.8.0"
-      "sha256-tvbrL7uePzZqIa4F2Jz2YfXhKDpjn9zA4ZUO/xReaMo=";
+    buildTypesAiobotocorePackage "iotdeviceadvisor" "3.9.0"
+      "sha256-EIEqNPreIbWxX0sZuz36xoZk3cLNjdOw++8u8CpRStQ=";
 
   types-aiobotocore-iotevents =
     buildTypesAiobotocorePackage "iotevents" "3.7.0"
@@ -716,148 +716,148 @@ in
       "sha256-WzdCGMVRCl8x+UswlyApMYMYT3Rvtng0ID2YyV08NzA=";
 
   types-aiobotocore-iotfleetwise =
-    buildTypesAiobotocorePackage "iotfleetwise" "3.8.0"
-      "sha256-Yogb6BJQXzIlnKUHmDwv3MySFwjyT9zZ1l0GwFMhtSo=";
+    buildTypesAiobotocorePackage "iotfleetwise" "3.9.0"
+      "sha256-qaznIJlkBQKvGegXw1Y0+aGmgcrMpOp+d7O9IQvM3hU=";
 
   types-aiobotocore-iotsecuretunneling =
-    buildTypesAiobotocorePackage "iotsecuretunneling" "3.8.0"
-      "sha256-zaypX8ZPF5KMxGPMbAGn88ZCzYOj0uqZMIgiTdJUBUA=";
+    buildTypesAiobotocorePackage "iotsecuretunneling" "3.9.0"
+      "sha256-gHbqrTjY0xkwCBa0vJNgdNf5irEvPHQwAKOvzx3JPdw=";
 
   types-aiobotocore-iotsitewise =
-    buildTypesAiobotocorePackage "iotsitewise" "3.8.0"
-      "sha256-XGCAqsutuDmspoyT6SCaYiZe1mwnYA0rMP3ejNYVQts=";
+    buildTypesAiobotocorePackage "iotsitewise" "3.9.0"
+      "sha256-1AJeyA1oQoddEgTnHgnRQV+5TQtFRjv1Am1gyiQicVs=";
 
   types-aiobotocore-iotthingsgraph =
-    buildTypesAiobotocorePackage "iotthingsgraph" "3.8.0"
-      "sha256-+e2DcbAcMDQTdYBsJuDHmd9ti05FMJmZ5V/DCl2nKaY=";
+    buildTypesAiobotocorePackage "iotthingsgraph" "3.9.0"
+      "sha256-dUR+U9v2kzCGzlGQxvLV3j69ap8wEZJwcfrSoXVAj1s=";
 
   types-aiobotocore-iottwinmaker =
-    buildTypesAiobotocorePackage "iottwinmaker" "3.8.0"
-      "sha256-5xAdeSjEA/VZUmbtOtbK5oiTwQUPDTr1rnG40+LfIx0=";
+    buildTypesAiobotocorePackage "iottwinmaker" "3.9.0"
+      "sha256-gpMSd++owsr408IM5xLuoDSc5fL6pTFaBCBjKJAcE8s=";
 
   types-aiobotocore-iotwireless =
-    buildTypesAiobotocorePackage "iotwireless" "3.8.0"
-      "sha256-5PR1jssqq+eKSMk6vN0M29UxFdwfdYjekZAruvgSYSg=";
+    buildTypesAiobotocorePackage "iotwireless" "3.9.0"
+      "sha256-l5Lll8LUpatGYUzDelb7qrd5uMZL/bVxEhSQ9Hgv0Iw=";
 
   types-aiobotocore-ivs =
-    buildTypesAiobotocorePackage "ivs" "3.8.0"
-      "sha256-rw/PD66oAlO7Y1v6xaU54gHzwNgPhymA75gZov5KbmU=";
+    buildTypesAiobotocorePackage "ivs" "3.9.0"
+      "sha256-LlucdJiPuk/u3bzpthgKZgB6iiojESpMkq49Lic8/Co=";
 
   types-aiobotocore-ivs-realtime =
-    buildTypesAiobotocorePackage "ivs-realtime" "3.8.0"
-      "sha256-yXfvCFy016YXMM5CjQ6amOnupC/sWWXlY8Ya46fy/Q0=";
+    buildTypesAiobotocorePackage "ivs-realtime" "3.9.0"
+      "sha256-l3Wl/oFgaZBdd4fofBSY4aUUu8BmxYiepVUBE7HIA7s=";
 
   types-aiobotocore-ivschat =
-    buildTypesAiobotocorePackage "ivschat" "3.8.0"
-      "sha256-0A/W/mnF88Nhi+hI/us104wPyJ93yVtfEDF7/rfQLGA=";
+    buildTypesAiobotocorePackage "ivschat" "3.9.0"
+      "sha256-sXMRPEfVwzAjlcodGQrymeXsJ9jFu6mmfWTX5lYkvIY=";
 
   types-aiobotocore-kafka =
-    buildTypesAiobotocorePackage "kafka" "3.8.0"
-      "sha256-/NCIq5fPq4ou2s8ERei2FMLjaUfdAqCmoTABPjUFSxM=";
+    buildTypesAiobotocorePackage "kafka" "3.9.0"
+      "sha256-cCzaLcGdEwNISnnUal4RsV4h8oM7hKUdqD2jmYPE5hI=";
 
   types-aiobotocore-kafkaconnect =
-    buildTypesAiobotocorePackage "kafkaconnect" "3.8.0"
-      "sha256-rAAr+SlpItRjwbMhn+ZOOzE771lvbFCVJdzY5KOrnrk=";
+    buildTypesAiobotocorePackage "kafkaconnect" "3.9.0"
+      "sha256-OkEQUrI5aP9u4TUKFtw8VEZsfwLqYgtvH/8cjg5pqg4=";
 
   types-aiobotocore-kendra =
-    buildTypesAiobotocorePackage "kendra" "3.8.0"
-      "sha256-huXu2WzRlU0Oqi1T0pJeFbcpBdOPNX99fxm1LLD4VG4=";
+    buildTypesAiobotocorePackage "kendra" "3.9.0"
+      "sha256-5ik/+OONTyatEvqV7SzbdGShdoUkxlx1B1WJuv/aM4A=";
 
   types-aiobotocore-kendra-ranking =
-    buildTypesAiobotocorePackage "kendra-ranking" "3.8.0"
-      "sha256-h2EEdT05YIGgMxGrJim2z2gbu9AEPPBGgLeK5NR5NSc=";
+    buildTypesAiobotocorePackage "kendra-ranking" "3.9.0"
+      "sha256-EVFQe7Rms6H56DZofAGzLY5FtM6friTQTLjCUeLTyLI=";
 
   types-aiobotocore-keyspaces =
-    buildTypesAiobotocorePackage "keyspaces" "3.8.0"
-      "sha256-oURHyFE4CmtYgKeh9Un4we5/jARmS2xkDVYF3BjX8CY=";
+    buildTypesAiobotocorePackage "keyspaces" "3.9.0"
+      "sha256-HvmzpiRT82tzf3U8WdTSC+ZvOVRRUAdmg51+ZQMesgo=";
 
   types-aiobotocore-kinesis =
-    buildTypesAiobotocorePackage "kinesis" "3.8.0"
-      "sha256-mBIHJXjPoRLabwbhfyFHU2Wv21JdE4EBFAf/ocv95sM=";
+    buildTypesAiobotocorePackage "kinesis" "3.9.0"
+      "sha256-7K8d6/Vk2Ie7jvnLsodvYuBku95Sv1mfxKFA8S7pvc8=";
 
   types-aiobotocore-kinesis-video-archived-media =
-    buildTypesAiobotocorePackage "kinesis-video-archived-media" "3.8.0"
-      "sha256-kgJ5SCIXcz9ztkRtOMxOkC4nv/u8PXTBmN83fa0hQ0E=";
+    buildTypesAiobotocorePackage "kinesis-video-archived-media" "3.9.0"
+      "sha256-uJeJyKdmjULeZwKYvqaLndlG2gJ8yTje4FyGVbBRCSg=";
 
   types-aiobotocore-kinesis-video-media =
-    buildTypesAiobotocorePackage "kinesis-video-media" "3.8.0"
-      "sha256-jyEOwGHkNQN18likJXyTv6yIv+/YJzdpvBhjDtUtg3Y=";
+    buildTypesAiobotocorePackage "kinesis-video-media" "3.9.0"
+      "sha256-C01287QCPRBwu2tBnENGCQ4akxHkH5aj/vYryhaW184=";
 
   types-aiobotocore-kinesis-video-signaling =
-    buildTypesAiobotocorePackage "kinesis-video-signaling" "3.8.0"
-      "sha256-SMUkYTv2NP93xpVulnBT4KBrctpA6u1lvdkH6btsnb8=";
+    buildTypesAiobotocorePackage "kinesis-video-signaling" "3.9.0"
+      "sha256-HTeni7lfL136lkjWrwcauroZOX/cXHuCJik+as1agJc=";
 
   types-aiobotocore-kinesis-video-webrtc-storage =
-    buildTypesAiobotocorePackage "kinesis-video-webrtc-storage" "3.8.0"
-      "sha256-VaCcwzAylyh3mSLQYf4vOi7J8l+S5fH9h+h+0h9wRCo=";
+    buildTypesAiobotocorePackage "kinesis-video-webrtc-storage" "3.9.0"
+      "sha256-86U0WHkvlC04jrfblkIlj58dyIaKvXmfvLuk51s0P4g=";
 
   types-aiobotocore-kinesisanalytics =
-    buildTypesAiobotocorePackage "kinesisanalytics" "3.8.0"
-      "sha256-1TBFgx//FZ5iqp9Skx2Nnv3D2nCG48mIkAGdo/FgrV8=";
+    buildTypesAiobotocorePackage "kinesisanalytics" "3.9.0"
+      "sha256-LXZaluWKfIUhgR9FQ4T6u9o9Lmc+k7WCwksVnfSCzso=";
 
   types-aiobotocore-kinesisanalyticsv2 =
-    buildTypesAiobotocorePackage "kinesisanalyticsv2" "3.8.0"
-      "sha256-1cLDZQ16ZArmsZnwcsxSngEyMKqhU/5Szwa8hMMIiTM=";
+    buildTypesAiobotocorePackage "kinesisanalyticsv2" "3.9.0"
+      "sha256-bEa0TURbK1amjGfRl7lDpAIiN+lTHXN+KDfgweTtYlI=";
 
   types-aiobotocore-kinesisvideo =
-    buildTypesAiobotocorePackage "kinesisvideo" "3.8.0"
-      "sha256-Q3n4qm2WSxdRRz8QHqOe9cNNTRm0QWt6eC2gRklQ2bE=";
+    buildTypesAiobotocorePackage "kinesisvideo" "3.9.0"
+      "sha256-3LdK5NLjnz8g5EZJmw6gH0yAvfNhU+UezZ8z4iJtFOA=";
 
   types-aiobotocore-kms =
-    buildTypesAiobotocorePackage "kms" "3.8.0"
-      "sha256-lod8LBtkel5M9uNcGN9qHB9euCpd9mcjUtV9xDV48zE=";
+    buildTypesAiobotocorePackage "kms" "3.9.0"
+      "sha256-k59k1hBIG3BHZmapfnndkxJRrhDxvVclcC1OLoots7E=";
 
   types-aiobotocore-lakeformation =
-    buildTypesAiobotocorePackage "lakeformation" "3.8.0"
-      "sha256-zBJGH6fWDGwvNELNYzctxiC3+22f3SI/IMS/z+iwr1E=";
+    buildTypesAiobotocorePackage "lakeformation" "3.9.0"
+      "sha256-jsKyKKis3xekXzzUvIl4z1CYr3jbGOoE0AliKUE4TFo=";
 
   types-aiobotocore-lambda =
-    buildTypesAiobotocorePackage "lambda" "3.8.0"
-      "sha256-7vLLgWhsOMoPcWMsPOGudyjs0f1wV1SH4A9T2hn1Zjo=";
+    buildTypesAiobotocorePackage "lambda" "3.9.0"
+      "sha256-uTpGTkaBgZRkLDyb793rsykH75jY1r0941M8Od8VqJA=";
 
   types-aiobotocore-lex-models =
-    buildTypesAiobotocorePackage "lex-models" "3.8.0"
-      "sha256-jdy7WhiaiZOK6XvgHEqp1zQ/3bEs7vF8b2Pj7IJi45A=";
+    buildTypesAiobotocorePackage "lex-models" "3.9.0"
+      "sha256-uZ1Zd/1+gbeoo53u1nfx09Li45D0uzRjYAVv2kxAqSs=";
 
   types-aiobotocore-lex-runtime =
-    buildTypesAiobotocorePackage "lex-runtime" "3.8.0"
-      "sha256-1/4zdVgYZumB011ZK8+gPpUh647+rUmkskVfxdPHSgk=";
+    buildTypesAiobotocorePackage "lex-runtime" "3.9.0"
+      "sha256-KyS8qk9nbikFEDFZXBdxt4JGAbk41QZTpGz6EQYKWgQ=";
 
   types-aiobotocore-lexv2-models =
-    buildTypesAiobotocorePackage "lexv2-models" "3.8.0"
-      "sha256-VQD2eEuv4rsBixQJGsTV3Ndz6pcswhOB0OzBzXp/FLk=";
+    buildTypesAiobotocorePackage "lexv2-models" "3.9.0"
+      "sha256-vMNX9viB9hu9AKDHb5KbzUq3vaZDBAgUA5cq5teAoYw=";
 
   types-aiobotocore-lexv2-runtime =
-    buildTypesAiobotocorePackage "lexv2-runtime" "3.8.0"
-      "sha256-f9NlmQn80W8sNI+a7un7hWI75KNwnTU5lu8kwbSmKb8=";
+    buildTypesAiobotocorePackage "lexv2-runtime" "3.9.0"
+      "sha256-c2fNB4BrY0wP5Syt8FWZduHnYCtLqWwe5oM7b4OLA20=";
 
   types-aiobotocore-license-manager =
-    buildTypesAiobotocorePackage "license-manager" "3.8.0"
-      "sha256-8cNAO3Nz3kFIh0oGX+jdrzv0iTC7IeyzY2y8vigG1bU=";
+    buildTypesAiobotocorePackage "license-manager" "3.9.0"
+      "sha256-fesnmjTnAT+/rIJTMp5vrA2vaN5DHxMgjfIBE9ZT1ac=";
 
   types-aiobotocore-license-manager-linux-subscriptions =
-    buildTypesAiobotocorePackage "license-manager-linux-subscriptions" "3.8.0"
-      "sha256-qk6/UDjY7eozxMOMU1nZzStLQcTGa6qzuAnIeTnp2Wk=";
+    buildTypesAiobotocorePackage "license-manager-linux-subscriptions" "3.9.0"
+      "sha256-LQIc0aiCAXrjpTd9VwH0pCYe11hMVQnIr4wJrMeE/vQ=";
 
   types-aiobotocore-license-manager-user-subscriptions =
-    buildTypesAiobotocorePackage "license-manager-user-subscriptions" "3.8.0"
-      "sha256-3pz254sSbO9+3n1RmGz9ijZ5yjHSWNF5Suv87BQwNPo=";
+    buildTypesAiobotocorePackage "license-manager-user-subscriptions" "3.9.0"
+      "sha256-SSqlwdcGXdWcgoHrfRR+X+/4oidYr671P9aASghXQsI=";
 
   types-aiobotocore-lightsail =
-    buildTypesAiobotocorePackage "lightsail" "3.8.0"
-      "sha256-QHPLmYurrvAqMBWK0ShxbKMjd9fMwnPtHxPF/khk7u0=";
+    buildTypesAiobotocorePackage "lightsail" "3.9.0"
+      "sha256-Eki3OGc28wiYluTjH6CDOOzH397lC9Bg3Co+4njrE2E=";
 
   types-aiobotocore-location =
-    buildTypesAiobotocorePackage "location" "3.8.0"
-      "sha256-ZDnwMOwYDHTFGh5pO6oIO+9VSP3FrcOOvEeLL1o5+D8=";
+    buildTypesAiobotocorePackage "location" "3.9.0"
+      "sha256-VL2qylZvLBsnyB7ymD0dEJt1/x+9OO2a1Bc7iBHC4NY=";
 
   types-aiobotocore-logs =
-    buildTypesAiobotocorePackage "logs" "3.8.0"
-      "sha256-cOs24Ubxda0lHuEqNMWUWBRIFc+viNqzWiyhRUdtVQo=";
+    buildTypesAiobotocorePackage "logs" "3.9.0"
+      "sha256-3YS2MGwFWUYW48H277N1lYxAxjBSe+2/qVSyXXtC0bE=";
 
   types-aiobotocore-lookoutequipment =
-    buildTypesAiobotocorePackage "lookoutequipment" "3.8.0"
-      "sha256-ozpbCLckple24vE5SoKmrMYcG6bueGRcm9K+/h3aofA=";
+    buildTypesAiobotocorePackage "lookoutequipment" "3.9.0"
+      "sha256-62PwLcY2MjJ7uSgU7b9A2i/cMOhTAICHJ276fUH8La8=";
 
   types-aiobotocore-lookoutmetrics =
     buildTypesAiobotocorePackage "lookoutmetrics" "2.24.2"
@@ -868,164 +868,164 @@ in
       "sha256-HvNqynXLpYFJceCmrlncodqWuoczilMB8QtbCS5pcDM=";
 
   types-aiobotocore-m2 =
-    buildTypesAiobotocorePackage "m2" "3.8.0"
-      "sha256-tu3INobdh97DVaVSL6jhihffTOaXAuXwMRJ7IygAM58=";
+    buildTypesAiobotocorePackage "m2" "3.9.0"
+      "sha256-3PhKAGXhTMMI3NH+7nk+tGYMDu9h4AQnyL1stMTMn50=";
 
   types-aiobotocore-machinelearning =
-    buildTypesAiobotocorePackage "machinelearning" "3.8.0"
-      "sha256-xz7Z9lMcYt7defxAjQh1hcz3KlgaiXzXm+kuyd6K7jg=";
+    buildTypesAiobotocorePackage "machinelearning" "3.9.0"
+      "sha256-zISasp6FRv3uBr6/wpi77IupBJXtAzmsMAt+woPvv78=";
 
   types-aiobotocore-macie =
     buildTypesAiobotocorePackage "macie" "2.7.0"
       "sha256-hJJtGsK2b56nKX1ZhiarC+ffyjHYWRiC8II4oyDZWWw=";
 
   types-aiobotocore-macie2 =
-    buildTypesAiobotocorePackage "macie2" "3.8.0"
-      "sha256-WnEfs2fgIFZWgZzUVYdhWxrfvoDPpse2YilpH2FsM1s=";
+    buildTypesAiobotocorePackage "macie2" "3.9.0"
+      "sha256-FoiA8hE34EK8kRpH65KumSop4wU6hg/ZdC6UWOeNzZk=";
 
   types-aiobotocore-managedblockchain =
-    buildTypesAiobotocorePackage "managedblockchain" "3.8.0"
-      "sha256-7UN+fAnnRG+Yi3dHDT+R/BgrLpHNQaN89rmfZb55Ipg=";
+    buildTypesAiobotocorePackage "managedblockchain" "3.9.0"
+      "sha256-6uGPtBpoqyFkbdZvk8B+qU3OjNVrxOvW7RCIy7UOUUs=";
 
   types-aiobotocore-managedblockchain-query =
-    buildTypesAiobotocorePackage "managedblockchain-query" "3.8.0"
-      "sha256-lDQW4Uo/qhurLCKdXEWOPyIcdVqox23QRYtGFlnOHJM=";
+    buildTypesAiobotocorePackage "managedblockchain-query" "3.9.0"
+      "sha256-sLfZzNcI2dw8Ia6n2rL83MSocleMVH5G9kKqtGcuZj0=";
 
   types-aiobotocore-marketplace-catalog =
-    buildTypesAiobotocorePackage "marketplace-catalog" "3.8.0"
-      "sha256-J5+DxPPGvlPd2eic4cimuwk4MGXY9p9siLHvqGxNjCs=";
+    buildTypesAiobotocorePackage "marketplace-catalog" "3.9.0"
+      "sha256-Hy/2LnwMVTzi5XuakC+3/am/Lxdp7EtULAOPxDWEx2E=";
 
   types-aiobotocore-marketplace-entitlement =
-    buildTypesAiobotocorePackage "marketplace-entitlement" "3.8.0"
-      "sha256-+sAcUqwa2XAUNQ4HCBhCBxwkWDR/GMmT83/naBHFio0=";
+    buildTypesAiobotocorePackage "marketplace-entitlement" "3.9.0"
+      "sha256-sX9qtYeh+1yDqPcrTL9HRSgufQBiSSs86aPHnPPV8WU=";
 
   types-aiobotocore-marketplacecommerceanalytics =
-    buildTypesAiobotocorePackage "marketplacecommerceanalytics" "3.8.0"
-      "sha256-dV1yF+Ltf7XSYkEtQptQ1XggS2+zOq7qufW2PrOQBnQ=";
+    buildTypesAiobotocorePackage "marketplacecommerceanalytics" "3.9.0"
+      "sha256-DAQu0hk53Nayib/0Ud315wulKMjSrC1MLh/CjY+C6Lc=";
 
   types-aiobotocore-mediaconnect =
-    buildTypesAiobotocorePackage "mediaconnect" "3.8.0"
-      "sha256-lZBE16p54nyEBLEiQKISDf6og63Ks9OOU61gUh/f6cw=";
+    buildTypesAiobotocorePackage "mediaconnect" "3.9.0"
+      "sha256-DejWlR/PYdqMt3+03JLxqkP0cIeYk18rtJrvPxoRRoM=";
 
   types-aiobotocore-mediaconvert =
-    buildTypesAiobotocorePackage "mediaconvert" "3.8.0"
-      "sha256-LIoZJQx4VquorbRYkEGSOXC3pZPtE8xBrZaYCGvjPv0=";
+    buildTypesAiobotocorePackage "mediaconvert" "3.9.0"
+      "sha256-rzmBT1YAqvu+HSBgHsfPxzRrEdG9YHLoK0EOGd+Y5ac=";
 
   types-aiobotocore-medialive =
-    buildTypesAiobotocorePackage "medialive" "3.8.0"
-      "sha256-UpiSk5rA6Oo7AmRenzktgyBUMriaji1hxBCfAnW7L64=";
+    buildTypesAiobotocorePackage "medialive" "3.9.0"
+      "sha256-B2FVQewSi9V2QaQvPQMbaos4VEdnJi+xjAvCL3yPRmw=";
 
   types-aiobotocore-mediapackage =
-    buildTypesAiobotocorePackage "mediapackage" "3.8.0"
-      "sha256-D83ZhZrKaiICVjxmvxp7t9ZHZM1O1Zl5cspzaULHYfw=";
+    buildTypesAiobotocorePackage "mediapackage" "3.9.0"
+      "sha256-1xOPDm1N0QRMBU3iEsYxkS/mOLFd9sI3gk8TVuJUPCs=";
 
   types-aiobotocore-mediapackage-vod =
-    buildTypesAiobotocorePackage "mediapackage-vod" "3.8.0"
-      "sha256-v7zj1usdOPaxmhBVnGsSqny7DlNn3Z7MUY7HFWpyfV0=";
+    buildTypesAiobotocorePackage "mediapackage-vod" "3.9.0"
+      "sha256-qGvjLKKVR0tB32iC2GxMphSNkJ2zwEL99fiGuFSwWcw=";
 
   types-aiobotocore-mediapackagev2 =
-    buildTypesAiobotocorePackage "mediapackagev2" "3.8.0"
-      "sha256-symkhiZs8OkjSdbp52R7TTVhih2a3unxvPKqN6CCpwQ=";
+    buildTypesAiobotocorePackage "mediapackagev2" "3.9.0"
+      "sha256-NTA8wwTN8NUTTuZ2ea/13wNiNyWc9+oOavHQcLTbv2E=";
 
   types-aiobotocore-mediastore =
-    buildTypesAiobotocorePackage "mediastore" "3.8.0"
-      "sha256-ctWui2wOqCfTGNgrfNOLx5py2zSxx40Li6w0IWGRbmw=";
+    buildTypesAiobotocorePackage "mediastore" "3.9.0"
+      "sha256-GWOOOWbYD8+3Q+c/saZP3T1TmdLplDQjG/Aa4lZIdro=";
 
   types-aiobotocore-mediastore-data =
-    buildTypesAiobotocorePackage "mediastore-data" "3.8.0"
-      "sha256-oS1Ewj4mg0oC6Cj2rp+FxfzdhrRk4WL8eqnZIfbRGBc=";
+    buildTypesAiobotocorePackage "mediastore-data" "3.9.0"
+      "sha256-iv99h98IhP4MIGsOjW9FEfGZflO3wBA89rd5BxzH6Yg=";
 
   types-aiobotocore-mediatailor =
-    buildTypesAiobotocorePackage "mediatailor" "3.8.0"
-      "sha256-DKvktjROiAhR0sYL3f5Kbxf7NDmQs0cI1oXdF+H7Dc8=";
+    buildTypesAiobotocorePackage "mediatailor" "3.9.0"
+      "sha256-76l36PhudC3uXkRq6EpQGYzJ1pJ9kmFN33MX+jFgPBA=";
 
   types-aiobotocore-medical-imaging =
-    buildTypesAiobotocorePackage "medical-imaging" "3.8.0"
-      "sha256-fklKVVPLhZP86zoLgTzBWixEa6cR9qkwXOzAxcWvBHs=";
+    buildTypesAiobotocorePackage "medical-imaging" "3.9.0"
+      "sha256-FHa218mbzk8hePrt56aXHu9o/hsMo5BCY9zHozdp/iE=";
 
   types-aiobotocore-memorydb =
-    buildTypesAiobotocorePackage "memorydb" "3.8.0"
-      "sha256-mU044LDeWhZBVkev4uuXO8E7PGex8a6tBSuFrQk+kc8=";
+    buildTypesAiobotocorePackage "memorydb" "3.9.0"
+      "sha256-cCSLEW7crUeqVi2/+X5wa5g45fS/yiXI+2ilPiWXZgM=";
 
   types-aiobotocore-meteringmarketplace =
-    buildTypesAiobotocorePackage "meteringmarketplace" "3.8.0"
-      "sha256-jLqguMoVgDmxp7BgcfHkJlOICBjfQ0ncr/CSuayMvUI=";
+    buildTypesAiobotocorePackage "meteringmarketplace" "3.9.0"
+      "sha256-ALZIywh8fN64uiNStCa/TGStC0JY8Gkd21yCZ0G4Ug8=";
 
   types-aiobotocore-mgh =
-    buildTypesAiobotocorePackage "mgh" "3.8.0"
-      "sha256-5u4c2Iq0Z/DdoEXMeJrqRJq0Pq8y23RPCs74FZSdPj8=";
+    buildTypesAiobotocorePackage "mgh" "3.9.0"
+      "sha256-uhx00ZBB/xkFD4u0uzJ5jHTOUbcFZCMrXNccsMeU9Rk=";
 
   types-aiobotocore-mgn =
-    buildTypesAiobotocorePackage "mgn" "3.8.0"
-      "sha256-/IDxkXpXYZ7NiwgRHr9cFqgEfyvQ3hXQAewMFPiVk78=";
+    buildTypesAiobotocorePackage "mgn" "3.9.0"
+      "sha256-wOAMtrWWHwhNbc4GSikSeKPV+O9JxBKkloHmKg9RIc4=";
 
   types-aiobotocore-migration-hub-refactor-spaces =
-    buildTypesAiobotocorePackage "migration-hub-refactor-spaces" "3.8.0"
-      "sha256-bYL2KIZEHc8HzpnOeSx5L3UxgfgW+XrG/VJ00nikbB0=";
+    buildTypesAiobotocorePackage "migration-hub-refactor-spaces" "3.9.0"
+      "sha256-vzwFcFCRmJlW8KP1b/LC0hl/72kEtGp8mXI1dHhdJGQ=";
 
   types-aiobotocore-migrationhub-config =
-    buildTypesAiobotocorePackage "migrationhub-config" "3.8.0"
-      "sha256-BxI8KWGoIxNFNXRRz0DRo2Sz5xkg9nzPtDHq+0VmutU=";
+    buildTypesAiobotocorePackage "migrationhub-config" "3.9.0"
+      "sha256-2sv2aI+ww+bLJ4tx1SAxPlka00UgbduHj6P3C8C+AG4=";
 
   types-aiobotocore-migrationhuborchestrator =
-    buildTypesAiobotocorePackage "migrationhuborchestrator" "3.8.0"
-      "sha256-eZNeyVD/zx1ePuw1Ugnqj5nZMzqI5Vf3FXJLHFXPKCg=";
+    buildTypesAiobotocorePackage "migrationhuborchestrator" "3.9.0"
+      "sha256-83fWZvUsyx9DpHzraR8YGHpvmJ1gcF8aXqhEHrZcpeI=";
 
   types-aiobotocore-migrationhubstrategy =
-    buildTypesAiobotocorePackage "migrationhubstrategy" "3.8.0"
-      "sha256-Q4APJE/eQ+8il1CQVEJTuVsIuNQ36On/riIfMnnqQgQ=";
+    buildTypesAiobotocorePackage "migrationhubstrategy" "3.9.0"
+      "sha256-bQ0IzC4xFnTv9d5Z/qjithhHjTPdU7lvbKxelK/Gsb8=";
 
   types-aiobotocore-mobile =
     buildTypesAiobotocorePackage "mobile" "2.13.2"
       "sha256-OxB91BCAmYnY72JBWZaBlEkpAxN2Q5aY4i1Pt3eD9hc=";
 
   types-aiobotocore-mq =
-    buildTypesAiobotocorePackage "mq" "3.8.0"
-      "sha256-eew4+yeRvT7uUuZu1IwzP2qwHkjADvZRmTe3xSZVUHY=";
+    buildTypesAiobotocorePackage "mq" "3.9.0"
+      "sha256-zxc1geFwd/m1xU8FEC8iz7I/Itbno/eZbpuixwX8c7A=";
 
   types-aiobotocore-mturk =
-    buildTypesAiobotocorePackage "mturk" "3.8.0"
-      "sha256-lmcFY4eKCULjOCess2UeEqmUStpOk1DuNOqJj3EJGgw=";
+    buildTypesAiobotocorePackage "mturk" "3.9.0"
+      "sha256-E7QU6wSTDwxF3Vwi7bhsvGXh45brUPYu2jXAf90TJS4=";
 
   types-aiobotocore-mwaa =
-    buildTypesAiobotocorePackage "mwaa" "3.8.0"
-      "sha256-2q1Ju+70xhikArmKdIfxRXFBVUa8x3EV7/pjfA8E9YE=";
+    buildTypesAiobotocorePackage "mwaa" "3.9.0"
+      "sha256-rw5F0Dzaxm5VKrgMqLsB/SOGlGHuhmNdERWor4DM3PM=";
 
   types-aiobotocore-neptune =
-    buildTypesAiobotocorePackage "neptune" "3.8.0"
-      "sha256-0EHB+tUKqpKhWm3ykARXvyU5fmP+FyanPin0qn8zA6M=";
+    buildTypesAiobotocorePackage "neptune" "3.9.0"
+      "sha256-DDRT7uCCw/viTYdC55NHKLdGhXzR/bONRkZfKoO9LVk=";
 
   types-aiobotocore-network-firewall =
-    buildTypesAiobotocorePackage "network-firewall" "3.8.0"
-      "sha256-x0xxdxHZCU8Shovn8F1YaBkEAbnKw0xWA/KPeC+BUvE=";
+    buildTypesAiobotocorePackage "network-firewall" "3.9.0"
+      "sha256-BbtowObW0Zx9mEqnQgEYEChMKoLUzPREirRHoLjdFAc=";
 
   types-aiobotocore-networkmanager =
-    buildTypesAiobotocorePackage "networkmanager" "3.8.0"
-      "sha256-aN4h4udMGDx6REgK2BDp3ADK8YHrnbSdZskr5WyMRqo=";
+    buildTypesAiobotocorePackage "networkmanager" "3.9.0"
+      "sha256-LsEf2Hc5y1PG6gZsU0Pmwpf2ST8L08xuwyZzC8OaTg4=";
 
   types-aiobotocore-networkmonitor =
-    buildTypesAiobotocorePackage "networkmonitor" "3.8.0"
-      "sha256-MbEMeXR6x9Dzu6YakHlQAuwH/1hTl/+X8102SalQElE=";
+    buildTypesAiobotocorePackage "networkmonitor" "3.9.0"
+      "sha256-vjd3hn3jW3rNgNSl2pMbWWHwrC2TdxTuTqcehpes58Y=";
 
   types-aiobotocore-nimble =
     buildTypesAiobotocorePackage "nimble" "2.15.2"
       "sha256-PChX5Jbgr0d1YaTZU9AbX3cM7NrhkyunK6/X3l+I8Q0=";
 
   types-aiobotocore-oam =
-    buildTypesAiobotocorePackage "oam" "3.8.0"
-      "sha256-VoK+31HqheJv4WW95RbH0MEGIeBskZ0JHrVpgKqYjuM=";
+    buildTypesAiobotocorePackage "oam" "3.9.0"
+      "sha256-qVJYiZ2oHPmVldEVYrq8Uld173vU9xOVpM7GWqTlf+A=";
 
   types-aiobotocore-omics =
-    buildTypesAiobotocorePackage "omics" "3.8.0"
-      "sha256-4nhGLCkM0qiAK35yBFbhGSG7gJVsiiqv67lJRb12YiM=";
+    buildTypesAiobotocorePackage "omics" "3.9.0"
+      "sha256-1LHvlIOdq9UTzBoXraAxHAt1imaaqk49LplEXgbvoYE=";
 
   types-aiobotocore-opensearch =
-    buildTypesAiobotocorePackage "opensearch" "3.8.0"
-      "sha256-d0jbWssa20R1iLeDfBB01C7p2Kc0C7ILc/RrJOLD6q4=";
+    buildTypesAiobotocorePackage "opensearch" "3.9.0"
+      "sha256-5/MEsZ/Rq1L+Ir17TcOTsBurMUaYPEygRH/jcjldnZ0=";
 
   types-aiobotocore-opensearchserverless =
-    buildTypesAiobotocorePackage "opensearchserverless" "3.8.0"
-      "sha256-zMrlnrUdt587repiH9siJvBrC81v5DB6OcXuKyZ/RRM=";
+    buildTypesAiobotocorePackage "opensearchserverless" "3.9.0"
+      "sha256-DCwCNHm+UFQmAzBvV+YF0CPrEFKbTGy9Vs6yu95br04=";
 
   types-aiobotocore-opsworks =
     buildTypesAiobotocorePackage "opsworks" "2.24.2"
@@ -1036,92 +1036,92 @@ in
       "sha256-i+qoE5XXWpZ7dQeDagkD2MhnBjwbKTJYyZxATDh8h9M=";
 
   types-aiobotocore-organizations =
-    buildTypesAiobotocorePackage "organizations" "3.8.0"
-      "sha256-JaIvQwOaTvvXCgTwZGTzi6lRpZRS953Mc/MjZDHiNNI=";
+    buildTypesAiobotocorePackage "organizations" "3.9.0"
+      "sha256-P+V9mdnIJxB1xS+5eJGVdCG6dwfvn1o3UyUDUaH/Cq4=";
 
   types-aiobotocore-osis =
-    buildTypesAiobotocorePackage "osis" "3.8.0"
-      "sha256-hSk0D2JRC2DSG8qkpig2nMdwzAj5PoBNwpZmAtmgWMo=";
+    buildTypesAiobotocorePackage "osis" "3.9.0"
+      "sha256-+43gnBfzMLsfj3pEGX5GAOFKcIU5UP6TN2Z870jU/pc=";
 
   types-aiobotocore-outposts =
-    buildTypesAiobotocorePackage "outposts" "3.8.0"
-      "sha256-dYBP/dI9HUhmGfLJYl4+/RH801h27N8yAcHMS4VX4T8=";
+    buildTypesAiobotocorePackage "outposts" "3.9.0"
+      "sha256-20w97iuRx9LV+6BXNPtbkLBxCo5JuWi3+Zt3HKC/R8g=";
 
   types-aiobotocore-panorama =
     buildTypesAiobotocorePackage "panorama" "3.7.0"
       "sha256-yn1EAIvzNfFR1a3r8y9Ri5nOdprgEAYBuXw2Wt1hYIs=";
 
   types-aiobotocore-payment-cryptography =
-    buildTypesAiobotocorePackage "payment-cryptography" "3.8.0"
-      "sha256-4q1QYDmeVcxIkNq7z0OIE1aK8seWKhJtqFsaZQ5oC/Y=";
+    buildTypesAiobotocorePackage "payment-cryptography" "3.9.0"
+      "sha256-rICvttnXLUoh82jwJxnGvQZeGu6Cz5SgV8dgbKamdfY=";
 
   types-aiobotocore-payment-cryptography-data =
-    buildTypesAiobotocorePackage "payment-cryptography-data" "3.8.0"
-      "sha256-eGgQ9EM3ZMX/wpuyN7bU10IBD+k4WfuQ6vhbvFsOGaY=";
+    buildTypesAiobotocorePackage "payment-cryptography-data" "3.9.0"
+      "sha256-Y+tukohu/PPrdUzs+3MCa6Kdqnpd/R51xt56jZlZus4=";
 
   types-aiobotocore-personalize =
-    buildTypesAiobotocorePackage "personalize" "3.8.0"
-      "sha256-gTNNWV3BfpW+8RxChIT/020o0pP7fJV5XmQ0aHVpe1I=";
+    buildTypesAiobotocorePackage "personalize" "3.9.0"
+      "sha256-MeLV79CwcEXQ4mfbXMdqBqfSnTMSfjfzCzwi1DNvcaI=";
 
   types-aiobotocore-personalize-events =
-    buildTypesAiobotocorePackage "personalize-events" "3.8.0"
-      "sha256-B1eYaw8kVq5VdCLvbHYdsAiKGi3gAAUDBt3SxH3o1ak=";
+    buildTypesAiobotocorePackage "personalize-events" "3.9.0"
+      "sha256-vcXQ0sXvAlhMIV21OZYZ5fzVkqC6i0wybBMKYNZ7bR0=";
 
   types-aiobotocore-personalize-runtime =
-    buildTypesAiobotocorePackage "personalize-runtime" "3.8.0"
-      "sha256-Ja/Ul0q7BwrKzC9+snrsYzVfB6PZ5tmNDgCWl0Hmp8Q=";
+    buildTypesAiobotocorePackage "personalize-runtime" "3.9.0"
+      "sha256-E0Jwk7rTjGrqZT/4JTemQGqNJj50uIM+SPUXZPv103Q=";
 
   types-aiobotocore-pi =
-    buildTypesAiobotocorePackage "pi" "3.8.0"
-      "sha256-WU4COLkd+390YWKb8UdxZUL5OOi0lEXqPkBJUxAMBAw=";
+    buildTypesAiobotocorePackage "pi" "3.9.0"
+      "sha256-VJ+5FE7L/pOGujJ0U9BbgOYCAlaMJ1atQfLndtnJP6k=";
 
   types-aiobotocore-pinpoint =
-    buildTypesAiobotocorePackage "pinpoint" "3.8.0"
-      "sha256-1KPJkHGhHqATvvzeQLTyX09DtxUhtfSRBqWOs/SGF6c=";
+    buildTypesAiobotocorePackage "pinpoint" "3.9.0"
+      "sha256-Os2wWFLyQJ7SHG2dazy/jxlqiwb6j2m+1368KCg5J4A=";
 
   types-aiobotocore-pinpoint-email =
-    buildTypesAiobotocorePackage "pinpoint-email" "3.8.0"
-      "sha256-+2FHKZX4d7dY7q/wlw0he8wQb7fi1nMcq9tiLsP4a1o=";
+    buildTypesAiobotocorePackage "pinpoint-email" "3.9.0"
+      "sha256-8WHmxt2MYbqN8/bwq/4Co5oggt7Owi9Atfi4RjOySUc=";
 
   types-aiobotocore-pinpoint-sms-voice =
-    buildTypesAiobotocorePackage "pinpoint-sms-voice" "3.8.0"
-      "sha256-NtGcQU1j+LXng/BYGex7ftL3rtQJKDtZPuhKKSiZGtE=";
+    buildTypesAiobotocorePackage "pinpoint-sms-voice" "3.9.0"
+      "sha256-/3JOjhyQ5tWFRYFEQnCcdMFSquuoHI9s9XIkG3f2Hhc=";
 
   types-aiobotocore-pinpoint-sms-voice-v2 =
-    buildTypesAiobotocorePackage "pinpoint-sms-voice-v2" "3.8.0"
-      "sha256-mi5hfaAROkvhfYBAXQr1CPjGoOLqMsVjkqYmTQQDsBg=";
+    buildTypesAiobotocorePackage "pinpoint-sms-voice-v2" "3.9.0"
+      "sha256-5HQHJ5EFAUy/r+8xEGsxLItdYnPyiqXSCa5Pr6AgVdo=";
 
   types-aiobotocore-pipes =
-    buildTypesAiobotocorePackage "pipes" "3.8.0"
-      "sha256-P2Hu+qj36SDxpf9GXxpNc8aMTaxiIAsefT1eeLtAe6g=";
+    buildTypesAiobotocorePackage "pipes" "3.9.0"
+      "sha256-YL4fx9Ybxi6eEPqFqdpgFjUcMv+0DaS78kqKDLCTsmQ=";
 
   types-aiobotocore-polly =
-    buildTypesAiobotocorePackage "polly" "3.8.0"
-      "sha256-Ylsp/MRIw3oCh21QUp0/8TzqwKmAmo7xxcVB8t7iNCQ=";
+    buildTypesAiobotocorePackage "polly" "3.9.0"
+      "sha256-+bUdicBdGO6DmOHom1GJFZSeMnvXXxiVXfoXAGOQh5s=";
 
   types-aiobotocore-pricing =
-    buildTypesAiobotocorePackage "pricing" "3.8.0"
-      "sha256-0UYCz0HdXkycYk+w2E4H/AVrGWaFpQ94utXyBieiNO4=";
+    buildTypesAiobotocorePackage "pricing" "3.9.0"
+      "sha256-DOwvSKHtBiMKM0fl7nlKnaNmTk6nAqXppZa63eCpivA=";
 
   types-aiobotocore-privatenetworks =
     buildTypesAiobotocorePackage "privatenetworks" "2.22.0"
       "sha256-yaYvgVKcr3l2eq0dMzmQEZHxgblTLlVF9cZRnObiB7M=";
 
   types-aiobotocore-proton =
-    buildTypesAiobotocorePackage "proton" "3.8.0"
-      "sha256-x73B2DyuhOGtTBZwuoG7s/USu4c29Qs2mq9Qjc6SOYg=";
+    buildTypesAiobotocorePackage "proton" "3.9.0"
+      "sha256-A9+sL45zH1Vq4c38g0XoRnQVlxBscBmCKWVgf/uM9q0=";
 
   types-aiobotocore-qapps =
-    buildTypesAiobotocorePackage "qapps" "3.8.0"
-      "sha256-bXh+xsVd2Rzgz0ze73e6UqTyFR8V1mcNr+FGqIYotcw=";
+    buildTypesAiobotocorePackage "qapps" "3.9.0"
+      "sha256-y4424drt8fvRvd2LVrkwTmtBSjuJzVhsdt6uy1B4qks=";
 
   types-aiobotocore-qbusiness =
-    buildTypesAiobotocorePackage "qbusiness" "3.8.0"
-      "sha256-9E6QJ9/jEwo4Zm1vrSX8LmSvk0rNr63iAwyn5A3FipE=";
+    buildTypesAiobotocorePackage "qbusiness" "3.9.0"
+      "sha256-jTbxgGJRJDc/68fm172raG+B4IvxyaG03g07aC9Kgvw=";
 
   types-aiobotocore-qconnect =
-    buildTypesAiobotocorePackage "qconnect" "3.8.0"
-      "sha256-AAQfQECzT/PGyU3ZPlRAJdcKKe0oBejIcN+Uvg4Ae8Y=";
+    buildTypesAiobotocorePackage "qconnect" "3.9.0"
+      "sha256-gnhVhP3cHrWAeA/rbLNySLBn9XjIAypruGdrFDSrkok=";
 
   types-aiobotocore-qldb =
     buildTypesAiobotocorePackage "qldb" "2.24.2"
@@ -1132,196 +1132,196 @@ in
       "sha256-Lk9RLigcg4F/AsgKneBUoyPyeUh46ra+BLCw94b74eU=";
 
   types-aiobotocore-quicksight =
-    buildTypesAiobotocorePackage "quicksight" "3.8.0"
-      "sha256-Hy4YuHmQLl+8aQo+HNsaUhHlHx7ImLwVrV5XU1jp4Tg=";
+    buildTypesAiobotocorePackage "quicksight" "3.9.0"
+      "sha256-XwnZ/042BgVosbcswkj3Xn8sLoS62wZntXX4rbVN9mI=";
 
   types-aiobotocore-ram =
-    buildTypesAiobotocorePackage "ram" "3.8.0"
-      "sha256-8pj/XXHLXRqvWBNsVoKubplfV69aSVpHZnJKCU3Jijw=";
+    buildTypesAiobotocorePackage "ram" "3.9.0"
+      "sha256-5j1zJ0K2Q2I2Eh9bNMkWjAhPPkyHeKaxtix0kN4eh94=";
 
   types-aiobotocore-rbin =
-    buildTypesAiobotocorePackage "rbin" "3.8.0"
-      "sha256-66izw8WsRm5ry3antqdF4z8KEjqJkdqcICi1/gJvIJw=";
+    buildTypesAiobotocorePackage "rbin" "3.9.0"
+      "sha256-IFGcw9HJ8M0O9+W6J50uSEHe34uhKJ4+WQ6WRoKa4PI=";
 
   types-aiobotocore-rds =
-    buildTypesAiobotocorePackage "rds" "3.8.0"
-      "sha256-hYAZVdOkeDg1yQmnMj+3+obf776Q/hTJMdEJciROF54=";
+    buildTypesAiobotocorePackage "rds" "3.9.0"
+      "sha256-ctpBMzBStCW8FsXMnWpL3rZTw/p87jXRbIf7LgNGv+Y=";
 
   types-aiobotocore-rds-data =
-    buildTypesAiobotocorePackage "rds-data" "3.8.0"
-      "sha256-s7sEAW5AfVxmDRIqFydLFSrkKfVZkSDrJ8ddO7VbOxU=";
+    buildTypesAiobotocorePackage "rds-data" "3.9.0"
+      "sha256-uZG8ewqwAHVlJ2lcWe0dIqAmAoQmxLRcAGT/wTXOJ20=";
 
   types-aiobotocore-redshift =
-    buildTypesAiobotocorePackage "redshift" "3.8.0"
-      "sha256-tM5tEgTsiv6wwcogndckhahT1sX6jwW9gi8PqOR7QR8=";
+    buildTypesAiobotocorePackage "redshift" "3.9.0"
+      "sha256-v0K5TX3JDg0Y+/VacXEkWrT7GNg/xRuv8I+6L+3g9Zc=";
 
   types-aiobotocore-redshift-data =
-    buildTypesAiobotocorePackage "redshift-data" "3.8.0"
-      "sha256-FKAr4sj2PlnWylszTjEo6pi6uyyIs9dUJgN5Z+PvF5c=";
+    buildTypesAiobotocorePackage "redshift-data" "3.9.0"
+      "sha256-ko7Ig0SNAToGWjq9PLxjqTa9aUlUamfs8O43kZBtk/w=";
 
   types-aiobotocore-redshift-serverless =
-    buildTypesAiobotocorePackage "redshift-serverless" "3.8.0"
-      "sha256-Q+2u1devvhGEhfrngDMtjieU4NomJW3qUIuEKC4Edrc=";
+    buildTypesAiobotocorePackage "redshift-serverless" "3.9.0"
+      "sha256-LotPy6GjBJAvTChNt0Gg1ylL3Kmc0pTOeU/tMxVyXq8=";
 
   types-aiobotocore-rekognition =
-    buildTypesAiobotocorePackage "rekognition" "3.8.0"
-      "sha256-p1VZoe1+XZjBR1vY+0ndaJpwQB2ETA8dCSqzB/nS6ds=";
+    buildTypesAiobotocorePackage "rekognition" "3.9.0"
+      "sha256-SDquakZGhR72xBpjGZiXKfvrOHT8m86rthjO2j30HRA=";
 
   types-aiobotocore-resiliencehub =
-    buildTypesAiobotocorePackage "resiliencehub" "3.8.0"
-      "sha256-ivZzzqLmWBduboe0I8jLcN5uTmjYXdSMsN3lFYxfbP4=";
+    buildTypesAiobotocorePackage "resiliencehub" "3.9.0"
+      "sha256-opuxNkgTKFy4shgzeKh0bkPQNbcVAc1lSxnu0mi416s=";
 
   types-aiobotocore-resource-explorer-2 =
-    buildTypesAiobotocorePackage "resource-explorer-2" "3.8.0"
-      "sha256-lrvZj2al00KLmIhR/TESNrAdr78QWoCPZNlw171/tkM=";
+    buildTypesAiobotocorePackage "resource-explorer-2" "3.9.0"
+      "sha256-ljx2MuLqPFVOUyS3+Sd4HP9OD+ic/gU9T0Xzm5nen3w=";
 
   types-aiobotocore-resource-groups =
-    buildTypesAiobotocorePackage "resource-groups" "3.8.0"
-      "sha256-gNjVc/S4ulJRIuzoUxCA1ZGgsdhrxIQnAsqUtSj0UsA=";
+    buildTypesAiobotocorePackage "resource-groups" "3.9.0"
+      "sha256-jwAemcnu78WwwAgKD0HdAt3Pm2adp3Zrk1vrxVFdpE4=";
 
   types-aiobotocore-resourcegroupstaggingapi =
-    buildTypesAiobotocorePackage "resourcegroupstaggingapi" "3.8.0"
-      "sha256-RnOTj6xMBmzoujaGvdoml6Uek2zTSVqmMxFIh1VFPzI=";
+    buildTypesAiobotocorePackage "resourcegroupstaggingapi" "3.9.0"
+      "sha256-sXLHeRD8tvXGB+2peXB9q77NYJxn0NNJXyrHGi0b4Ek=";
 
   types-aiobotocore-robomaker =
     buildTypesAiobotocorePackage "robomaker" "2.24.2"
       "sha256-EczunxMisSO9t2iYzXuzTeFiNalu2EyDRIOE7TW5fOg=";
 
   types-aiobotocore-rolesanywhere =
-    buildTypesAiobotocorePackage "rolesanywhere" "3.8.0"
-      "sha256-UUEMJgKqy37F8VxCYjjEsbrtD4vlunpFhjt0i9otsGE=";
+    buildTypesAiobotocorePackage "rolesanywhere" "3.9.0"
+      "sha256-h2uEAItFXoSKwysqASghyxLA1jMvFkNjMOPrC6Cg5Kw=";
 
   types-aiobotocore-route53 =
-    buildTypesAiobotocorePackage "route53" "3.8.0"
-      "sha256-BQ4Hyr2WZxohigUVtrOfoHiSfWd/eij8RASwTmoxo/M=";
+    buildTypesAiobotocorePackage "route53" "3.9.0"
+      "sha256-YybqERM8KUxG+NgH13Lst0b89+xBjo+EinAh4cWBMN0=";
 
   types-aiobotocore-route53-recovery-cluster =
-    buildTypesAiobotocorePackage "route53-recovery-cluster" "3.8.0"
-      "sha256-s6Vq+JkwQLDiqb9jTkp0YL7jIo9Lu9G/wQwqsWxzuZw=";
+    buildTypesAiobotocorePackage "route53-recovery-cluster" "3.9.0"
+      "sha256-XYXPFuhtqmpbn5HitxCLavyKxtXGm3wS/5JyaqEjKfM=";
 
   types-aiobotocore-route53-recovery-control-config =
-    buildTypesAiobotocorePackage "route53-recovery-control-config" "3.8.0"
-      "sha256-hcA0U0R3ZyKUTYnERs0WLSAYKnZHV1HpH8rcMFKLqHE=";
+    buildTypesAiobotocorePackage "route53-recovery-control-config" "3.9.0"
+      "sha256-ebS/6ubQKTAyHXWqNo8e4sd+uJut3pk0XFNILpZziSg=";
 
   types-aiobotocore-route53-recovery-readiness =
-    buildTypesAiobotocorePackage "route53-recovery-readiness" "3.8.0"
-      "sha256-L0FeJ+byISjFt8/W79yNPGDEnvFoNGD8yM3/yXaMQd4=";
+    buildTypesAiobotocorePackage "route53-recovery-readiness" "3.9.0"
+      "sha256-2np73Zk8AQ2FpHrg7SUfzAdGmCrY7wdlfM0/tLr1xnk=";
 
   types-aiobotocore-route53domains =
-    buildTypesAiobotocorePackage "route53domains" "3.8.0"
-      "sha256-xbAEjsrXh3FQFRh6KOK0yiYC1fcT9yMxMNHOS87c0r4=";
+    buildTypesAiobotocorePackage "route53domains" "3.9.0"
+      "sha256-FniUEKEG/V2t3UqjRhsugUBIG0IK2QE7xN1J+LlAi1g=";
 
   types-aiobotocore-route53resolver =
-    buildTypesAiobotocorePackage "route53resolver" "3.8.0"
-      "sha256-MHfRAsJk8bqPKO8oJb5fHcW4gY3BuAMCfuhgVZPOWzw=";
+    buildTypesAiobotocorePackage "route53resolver" "3.9.0"
+      "sha256-fzKx/N0a0zgBvdTHD/iO0AnQIyZDvBzLA9EkCtxH5GY=";
 
   types-aiobotocore-rum =
-    buildTypesAiobotocorePackage "rum" "3.8.0"
-      "sha256-KYOgvIR9GrLyeZiuIXALDgxQ99syNCtu/GjsSTeC1Bc=";
+    buildTypesAiobotocorePackage "rum" "3.9.0"
+      "sha256-Fklb5nxbj1mdhNpJ6hwCtlkv6nIcWF6F7hb9RxtWdok=";
 
   types-aiobotocore-s3 =
-    buildTypesAiobotocorePackage "s3" "3.8.0"
-      "sha256-RdQ3aM9XbMfBEJfbbEgGw6zF2o3KDw4OE7dYnd6NuJo=";
+    buildTypesAiobotocorePackage "s3" "3.9.0"
+      "sha256-v2l4qjDNKuW0nP1OavwtiZbsSGZ99OA9y1bXrm17BOg=";
 
   types-aiobotocore-s3control =
-    buildTypesAiobotocorePackage "s3control" "3.8.0"
-      "sha256-ACHYla+TkOioQ0/PBb5+oKMQflivMMjLajabtem1N98=";
+    buildTypesAiobotocorePackage "s3control" "3.9.0"
+      "sha256-npXOlTCUE/h4KBYehLkZZtZZEW7+B+WcCN8FB60yMM0=";
 
   types-aiobotocore-s3outposts =
-    buildTypesAiobotocorePackage "s3outposts" "3.8.0"
-      "sha256-oiGGCykPW9XdpqOdpeiouogncL+wYVWCCETElnu80i4=";
+    buildTypesAiobotocorePackage "s3outposts" "3.9.0"
+      "sha256-0m7+JqBaYqZbszX+Ol9GoapJrQ2aLoK4OY0QbLjsDYY=";
 
   types-aiobotocore-sagemaker =
-    buildTypesAiobotocorePackage "sagemaker" "3.8.0"
-      "sha256-r+nTiRlfE0u3R6cYkY7G25Mtwu27nm1306rK44dXNWU=";
+    buildTypesAiobotocorePackage "sagemaker" "3.9.0"
+      "sha256-hWCLUu/y+FzfEa0wsmOH8PlN62B/gL+m526gVO03XJQ=";
 
   types-aiobotocore-sagemaker-a2i-runtime =
-    buildTypesAiobotocorePackage "sagemaker-a2i-runtime" "3.8.0"
-      "sha256-H2nsfkX1WhVuRTx1txaeViz7xl/MghJIDrRE6frdPuA=";
+    buildTypesAiobotocorePackage "sagemaker-a2i-runtime" "3.9.0"
+      "sha256-5V3BVeUReyBfCnKilPC4png0j6Z69c/expTQItGbuI4=";
 
   types-aiobotocore-sagemaker-edge =
-    buildTypesAiobotocorePackage "sagemaker-edge" "3.8.0"
-      "sha256-6pXXypzArZxnRLPo2QPGJG1QUA8QFv71+g+OmTCKwuE=";
+    buildTypesAiobotocorePackage "sagemaker-edge" "3.9.0"
+      "sha256-nXmbpAn9TOg0rzW43P9f1f29d2VUbtAXXOCx4xiOCR8=";
 
   types-aiobotocore-sagemaker-featurestore-runtime =
-    buildTypesAiobotocorePackage "sagemaker-featurestore-runtime" "3.8.0"
-      "sha256-33uAsVV9vWVuwUZ54nFSRRPmX4hL+yUBoVtrRroexdA=";
+    buildTypesAiobotocorePackage "sagemaker-featurestore-runtime" "3.9.0"
+      "sha256-Ipl/B0+Qy5xYveRMVucaWb5KXRfz76vkH8pH/naH48Y=";
 
   types-aiobotocore-sagemaker-geospatial =
-    buildTypesAiobotocorePackage "sagemaker-geospatial" "3.8.0"
-      "sha256-y+Wvl2d5w98jH/EWw+itdU2OexegO9BYpQVfu6qqDV4=";
+    buildTypesAiobotocorePackage "sagemaker-geospatial" "3.9.0"
+      "sha256-7Ne1yA+vnnwuY8/zP1y7OVNraaQEkPJArsZpSSZh6o0=";
 
   types-aiobotocore-sagemaker-metrics =
-    buildTypesAiobotocorePackage "sagemaker-metrics" "3.8.0"
-      "sha256-uPlVbZxKBt3AbcauBjFFGXGrNe0tNCRQCkBVxWTf3KE=";
+    buildTypesAiobotocorePackage "sagemaker-metrics" "3.9.0"
+      "sha256-NfHkgCFvxAo+1Bz+xCoLDxejs144JyV13+Lh4x0tiGI=";
 
   types-aiobotocore-sagemaker-runtime =
-    buildTypesAiobotocorePackage "sagemaker-runtime" "3.8.0"
-      "sha256-/hhyDFyLfUqvLj5rTqGA1Za0YovELykHF4nEZmwcURg=";
+    buildTypesAiobotocorePackage "sagemaker-runtime" "3.9.0"
+      "sha256-iP9h6/xLRQvmAo7kF+fjB+uNacGtU9I9Ev0xv/vOs3M=";
 
   types-aiobotocore-savingsplans =
-    buildTypesAiobotocorePackage "savingsplans" "3.8.0"
-      "sha256-t25/mSJtBuk93SB4wHJCxkPPAmGzhEjDnJ55Bg34ONg=";
+    buildTypesAiobotocorePackage "savingsplans" "3.9.0"
+      "sha256-xWpSooygjyeoZ40GoWchPaX+XHWb6Hi+8bOJtbqTueY=";
 
   types-aiobotocore-scheduler =
-    buildTypesAiobotocorePackage "scheduler" "3.8.0"
-      "sha256-7t1Se3hvhUH0+ie5Z8ZmSdH/YIQrS6AA6un3GBs0OL8=";
+    buildTypesAiobotocorePackage "scheduler" "3.9.0"
+      "sha256-Wu+NBbSC9OufWCKvE0guLv37iY9QGKKFTFq7j0X9ho4=";
 
   types-aiobotocore-schemas =
-    buildTypesAiobotocorePackage "schemas" "3.8.0"
-      "sha256-nRFhabmiXsbrxP/mFCZrlia7II/VPxFWOci3/phJIbk=";
+    buildTypesAiobotocorePackage "schemas" "3.9.0"
+      "sha256-sQ7ti2Mg5soQtKjCyebE6fZEcAc4aoZhD83XfYF2Ajg=";
 
   types-aiobotocore-sdb =
-    buildTypesAiobotocorePackage "sdb" "3.8.0"
-      "sha256-SGybv5JCy/H4APcuz6G5iyTWRvznPzE0FMB1iZhfeYU=";
+    buildTypesAiobotocorePackage "sdb" "3.9.0"
+      "sha256-Dw1ZE0VwF2almwZuz1nKi2JDB1GR+6ficrfmAbl29Dw=";
 
   types-aiobotocore-secretsmanager =
-    buildTypesAiobotocorePackage "secretsmanager" "3.8.0"
-      "sha256-+xh+UAk7IV4B2NBynoo9zDCP8vuZbqMTFigj9xWziT0=";
+    buildTypesAiobotocorePackage "secretsmanager" "3.9.0"
+      "sha256-+PIx6haiFmb0q0g5W23BiZWOdY3vPShKF1w+hyg79mY=";
 
   types-aiobotocore-securityhub =
-    buildTypesAiobotocorePackage "securityhub" "3.8.0"
-      "sha256-F4GXvzkqRuKYrSz+vgNUH8kNlC+6QTV1uuTrjoju8JQ=";
+    buildTypesAiobotocorePackage "securityhub" "3.9.0"
+      "sha256-B57642giZ+ZT5FffjeFLQZM1QY6pChB1G0ZFYqODYiI=";
 
   types-aiobotocore-securitylake =
-    buildTypesAiobotocorePackage "securitylake" "3.8.0"
-      "sha256-VdDzfaUL/UKSa5bdwAEbUCvL4+5Y/Ln9cDy11bNGA9c=";
+    buildTypesAiobotocorePackage "securitylake" "3.9.0"
+      "sha256-URcB2b1mNFT7CsM5yn0Kz1t9L6ECbgJwR+/bmlNucOo=";
 
   types-aiobotocore-serverlessrepo =
-    buildTypesAiobotocorePackage "serverlessrepo" "3.8.0"
-      "sha256-0dsd7Vk5bSDNkIA4I1oSTkFnDGvBdo3U/PrBOeOln/M=";
+    buildTypesAiobotocorePackage "serverlessrepo" "3.9.0"
+      "sha256-GxKcZvKJBOn83EHRltkKE31Z42KXu9/bfmOTU5sUKRs=";
 
   types-aiobotocore-service-quotas =
-    buildTypesAiobotocorePackage "service-quotas" "3.8.0"
-      "sha256-fVwqzxnmY0bV9r5XxLzibVI5yVr/Gq+8pc8/ZwGIQCU=";
+    buildTypesAiobotocorePackage "service-quotas" "3.9.0"
+      "sha256-l5zOsP0G72Qu95s8Vkr8CL/CSGbqfPIgCRc51nkLP1g=";
 
   types-aiobotocore-servicecatalog =
-    buildTypesAiobotocorePackage "servicecatalog" "3.8.0"
-      "sha256-SJgWdSispGZJa/Rd5AjpGoHObS9XcNSLUXKFlDE3Kyo=";
+    buildTypesAiobotocorePackage "servicecatalog" "3.9.0"
+      "sha256-eM8MhhLmLm/C0ypf8JrhjJj7J2TFPxMXleAEGwX4Ylc=";
 
   types-aiobotocore-servicecatalog-appregistry =
-    buildTypesAiobotocorePackage "servicecatalog-appregistry" "3.8.0"
-      "sha256-OBQBp0ABQ98rd6xGwMRz7LNpN/gZwEMmQG0jEPWY4hI=";
+    buildTypesAiobotocorePackage "servicecatalog-appregistry" "3.9.0"
+      "sha256-Rc1gpXwPWviGq8qSqvZxXeRDy6jRzyKorW8+1/37TRc=";
 
   types-aiobotocore-servicediscovery =
-    buildTypesAiobotocorePackage "servicediscovery" "3.8.0"
-      "sha256-MXCvhBB4Hh8FDICYtTJ5284IvLHtQ5RE5mbh5kr0+z0=";
+    buildTypesAiobotocorePackage "servicediscovery" "3.9.0"
+      "sha256-2aTYrvFshKmbjbeCH5Rz0ljdb40MN0iq08Gma8NjboA=";
 
   types-aiobotocore-ses =
-    buildTypesAiobotocorePackage "ses" "3.8.0"
-      "sha256-Ciwb1+TWafzjk/IMbbDl37unH/9HO17seKfubLIhZvA=";
+    buildTypesAiobotocorePackage "ses" "3.9.0"
+      "sha256-OxoTdpZ55JCvUFFoMOZ61ojbby7rpyl+prJtZVqVd/M=";
 
   types-aiobotocore-sesv2 =
-    buildTypesAiobotocorePackage "sesv2" "3.8.0"
-      "sha256-eceYxj0YsHoGGyxLb7IaAw4NTIFhQRZDZBrgZpz7eAA=";
+    buildTypesAiobotocorePackage "sesv2" "3.9.0"
+      "sha256-9doewDhUqhbMo18jkE6oFidCfNfTqTgg6/aRoOP561I=";
 
   types-aiobotocore-shield =
-    buildTypesAiobotocorePackage "shield" "3.8.0"
-      "sha256-Ef7eR/fxBm5U0AtMng/igDSwnprh8Qsp34zDsq7Uzyc=";
+    buildTypesAiobotocorePackage "shield" "3.9.0"
+      "sha256-3B3I/phGCphUjG8KRB60D1C/Cb1juzXDIeWyk7fSOk8=";
 
   types-aiobotocore-signer =
-    buildTypesAiobotocorePackage "signer" "3.8.0"
-      "sha256-7bZO7gE9YDlozJLVBLXEjhY6Qvpyqd/lZJ8DJa9+Tl4=";
+    buildTypesAiobotocorePackage "signer" "3.9.0"
+      "sha256-NRc+AndZYGPs6HuSlJytBfVX0HccurMP2sz9LL7QUpc=";
 
   types-aiobotocore-simspaceweaver =
     buildTypesAiobotocorePackage "simspaceweaver" "3.7.0"
@@ -1336,162 +1336,162 @@ in
       "sha256-nlg8QppdMa4MMLUQZXcxnypzv5II9PqEtuVc09UmjKU=";
 
   types-aiobotocore-snow-device-management =
-    buildTypesAiobotocorePackage "snow-device-management" "3.8.0"
-      "sha256-2uis1mOwbktudjIYjILsnj/4mIiRUZ51Oopby77rae0=";
+    buildTypesAiobotocorePackage "snow-device-management" "3.9.0"
+      "sha256-slWED2tLxkdyfPSrFZSqkBtiXH43vq0BBWC8rYGiJZI=";
 
   types-aiobotocore-snowball =
-    buildTypesAiobotocorePackage "snowball" "3.8.0"
-      "sha256-xXv7nW94TeCdu5iIPG06NAm580G6qnSYZpHrYJndCwE=";
+    buildTypesAiobotocorePackage "snowball" "3.9.0"
+      "sha256-Z225AI63FnuuLXUS9fqsMuL0uezPVrNBIo4ztzNg4Eg=";
 
   types-aiobotocore-sns =
-    buildTypesAiobotocorePackage "sns" "3.8.0"
-      "sha256-Yg7DrHAZchgrY3Y0xV3bKWoeH6G7uhlNiZri5wJB3V0=";
+    buildTypesAiobotocorePackage "sns" "3.9.0"
+      "sha256-If/wXsR4olya2mlkckF0avpGccO2/+qjM3EhWUk4eBQ=";
 
   types-aiobotocore-sqs =
-    buildTypesAiobotocorePackage "sqs" "3.8.0"
-      "sha256-g0G0TfsbpBWWz0sCBVBpGCTT7XsQxpkgzIJm6C4Ffzw=";
+    buildTypesAiobotocorePackage "sqs" "3.9.0"
+      "sha256-rpE8UJfnn4LFQOZEDjvO55Ekfd0TLB5vjFKgLr5/XrU=";
 
   types-aiobotocore-ssm =
-    buildTypesAiobotocorePackage "ssm" "3.8.0"
-      "sha256-n++L1/HS0lJAZvbreLHF2jsfYCouxBQ1YwAxccZXh3Y=";
+    buildTypesAiobotocorePackage "ssm" "3.9.0"
+      "sha256-LDeX5XuDpyzOPRU27Xmdc4GdxOmX8ZAwTMAZz8r/v+w=";
 
   types-aiobotocore-ssm-contacts =
-    buildTypesAiobotocorePackage "ssm-contacts" "3.8.0"
-      "sha256-waBPsdCb6VYHl4ksss+5NBWS5TIDuy5PIjRUa5hjcFU=";
+    buildTypesAiobotocorePackage "ssm-contacts" "3.9.0"
+      "sha256-0FN1wZr7mpvN1hidZah2xvfLWzYqvKMd+euhvs9mzF8=";
 
   types-aiobotocore-ssm-incidents =
-    buildTypesAiobotocorePackage "ssm-incidents" "3.8.0"
-      "sha256-RT88KQ13QWrwm3CidVSZOtG4KcBP4vatFpVytUI+bhs=";
+    buildTypesAiobotocorePackage "ssm-incidents" "3.9.0"
+      "sha256-uEm0s0aF4lShRy9JNpq1yK4BpB1H0/bkIMqBsuYZoek=";
 
   types-aiobotocore-ssm-sap =
-    buildTypesAiobotocorePackage "ssm-sap" "3.8.0"
-      "sha256-7V7gm8gtycscQ7ZHJvitcL/sMgjV6FB/O3c4matZKig=";
+    buildTypesAiobotocorePackage "ssm-sap" "3.9.0"
+      "sha256-K6W1ZwZZKqVImzX8S/htf3Bs/xFtXfTy7g+rC64+GUk=";
 
   types-aiobotocore-sso =
-    buildTypesAiobotocorePackage "sso" "3.8.0"
-      "sha256-dkcBJ6jrBcHEKdQksTmsFfAer2G2g4spMTbMa/BjD/4=";
+    buildTypesAiobotocorePackage "sso" "3.9.0"
+      "sha256-/+m2OqMwz4/Aa3hh7j5k0lT5pjBgPPq0e+L5tfamHPE=";
 
   types-aiobotocore-sso-admin =
-    buildTypesAiobotocorePackage "sso-admin" "3.8.0"
-      "sha256-24C5jazNxBBmF3bapfJKM90T8kR5C08jazah/iAEI4g=";
+    buildTypesAiobotocorePackage "sso-admin" "3.9.0"
+      "sha256-OP0pFtGnR4Q6ajoFhKkseaeTnLjEd306XZAImpHkedc=";
 
   types-aiobotocore-sso-oidc =
-    buildTypesAiobotocorePackage "sso-oidc" "3.8.0"
-      "sha256-YFKPlVoOz3hrCDYHAk5ZWIB6XjA3Kua/fFfFgOZgkCg=";
+    buildTypesAiobotocorePackage "sso-oidc" "3.9.0"
+      "sha256-/C4k3fUyWr0rtc6one7iw7USlotaPx/8zZtWRQxv0bU=";
 
   types-aiobotocore-stepfunctions =
-    buildTypesAiobotocorePackage "stepfunctions" "3.8.0"
-      "sha256-OTgBMoSvpWIJHqdvkq/7efLEwghx8eu/+9N4Qrv040M=";
+    buildTypesAiobotocorePackage "stepfunctions" "3.9.0"
+      "sha256-0Hr6q+J66PtwhG7esbQArW8Rw7CDsc0TpfXK74Azg7Q=";
 
   types-aiobotocore-storagegateway =
-    buildTypesAiobotocorePackage "storagegateway" "3.8.0"
-      "sha256-9cWYie+8XvIV9lX8xQNM5HDmidnJHrYh7a6J8BsoNms=";
+    buildTypesAiobotocorePackage "storagegateway" "3.9.0"
+      "sha256-Y5mE4wxh3or8SHHqcKaCihGssehdkOF0ARfE+loeIrI=";
 
   types-aiobotocore-sts =
-    buildTypesAiobotocorePackage "sts" "3.8.0"
-      "sha256-DU2fZML4blGFKvylKqZab+YMCbM2my849IaxqlqtyVs=";
+    buildTypesAiobotocorePackage "sts" "3.9.0"
+      "sha256-+DsQBTPVi71A6XGumO2uKOEtZJITIPPy+6IUYoSPZfc=";
 
   types-aiobotocore-support =
-    buildTypesAiobotocorePackage "support" "3.8.0"
-      "sha256-o5Jt9CqyS34SHFTfiLs/wvV/eMGufPDubSwTFKWS4CU=";
+    buildTypesAiobotocorePackage "support" "3.9.0"
+      "sha256-PYfWYHlrS1xQ8cBi7npsZxe0+DSCbpznz6FwcivL2aE=";
 
   types-aiobotocore-support-app =
-    buildTypesAiobotocorePackage "support-app" "3.8.0"
-      "sha256-kWwhVzvk2Lb2FBcW08AUVglmYG1vSMQxXUap54ZDZLk=";
+    buildTypesAiobotocorePackage "support-app" "3.9.0"
+      "sha256-AivbPKXk0spK66z3BLIwWrxTieikIn+7a0ROwwpz1hk=";
 
   types-aiobotocore-swf =
-    buildTypesAiobotocorePackage "swf" "3.8.0"
-      "sha256-TUaFgJ4Y5tO3XraJye89wCRfYXSx90MlqYuq9R1A3IE=";
+    buildTypesAiobotocorePackage "swf" "3.9.0"
+      "sha256-r+eiyNzOx/ByGza9+oCCb/IEA7e4JMZPwFt4ViGFMCk=";
 
   types-aiobotocore-synthetics =
-    buildTypesAiobotocorePackage "synthetics" "3.8.0"
-      "sha256-jfzuXQ8+MEU7darrbKA/mSl8L+ibv3HoiVwWJAkSnEE=";
+    buildTypesAiobotocorePackage "synthetics" "3.9.0"
+      "sha256-FW6LFoKJBGxBbpXsxPg5SXUlWheGvMZXofnwwOjU6W4=";
 
   types-aiobotocore-textract =
-    buildTypesAiobotocorePackage "textract" "3.8.0"
-      "sha256-OZ2u0vQ+mjzG49shUSFJTdsS9FamI2u2bkceHGRjoVs=";
+    buildTypesAiobotocorePackage "textract" "3.9.0"
+      "sha256-oYZBVecvbl1/GOX4BKPHtgnDZvCh14OvbcKz3tvDJLc=";
 
   types-aiobotocore-timestream-query =
-    buildTypesAiobotocorePackage "timestream-query" "3.8.0"
-      "sha256-fIda+RpLRbalAAdWfg8aEHzNn+9Es7KllHQz1B4K8WA=";
+    buildTypesAiobotocorePackage "timestream-query" "3.9.0"
+      "sha256-z4+b/4fLXGNL4l2IByKSLYhLABS4z4vfXMIDC6KNybM=";
 
   types-aiobotocore-timestream-write =
-    buildTypesAiobotocorePackage "timestream-write" "3.8.0"
-      "sha256-AA3OeQ9BZY3R70RVDbQCPtyrPNj3YNtSNh1z3f9qiDs=";
+    buildTypesAiobotocorePackage "timestream-write" "3.9.0"
+      "sha256-pjYLCA4Lhddx1z/awZMu68lftoXg8abkc7SBHK3prwo=";
 
   types-aiobotocore-tnb =
-    buildTypesAiobotocorePackage "tnb" "3.8.0"
-      "sha256-/FDrVBs47zsYp4bSZ2OV5u7tFk12mafWG6eWle4iYII=";
+    buildTypesAiobotocorePackage "tnb" "3.9.0"
+      "sha256-9qtnLu1vohh+1J/s94FIBJjvTzYNw0x0+Dk9Nr49PLs=";
 
   types-aiobotocore-transcribe =
-    buildTypesAiobotocorePackage "transcribe" "3.8.0"
-      "sha256-1mIDDrE21TtgOMJfx4jzuk7DhmNLvhTsGrVnc3EhEN4=";
+    buildTypesAiobotocorePackage "transcribe" "3.9.0"
+      "sha256-mc3D1QfIMGk+6oDgB07bCmEhKlnxGQM+w96O2HWhk3A=";
 
   types-aiobotocore-transfer =
-    buildTypesAiobotocorePackage "transfer" "3.8.0"
-      "sha256-yUs2TlnOm3CaTdGEy8aYxuOHs6XWaolarAiR+3Tm3/4=";
+    buildTypesAiobotocorePackage "transfer" "3.9.0"
+      "sha256-lSiyFJvFnBtIQIc4P4hwSMorwenjvtfRtv1kAwcxbPc=";
 
   types-aiobotocore-translate =
-    buildTypesAiobotocorePackage "translate" "3.8.0"
-      "sha256-j+KY5PmGWI+dyeIo4MZ3P2bryKqSmmroUaESltrcfjE=";
+    buildTypesAiobotocorePackage "translate" "3.9.0"
+      "sha256-kmA48TUzjICyNF0R8oF8fFc4haeiIQ/veC11UwFMPGU=";
 
   types-aiobotocore-verifiedpermissions =
-    buildTypesAiobotocorePackage "verifiedpermissions" "3.8.0"
-      "sha256-nUBL8bCx82J0oiwzqUOImTUmd2s06uVaSWkf45RSk/I=";
+    buildTypesAiobotocorePackage "verifiedpermissions" "3.9.0"
+      "sha256-lu3Lju8c7EZEbpqRjmjfcBr7tvNR6mYLTObl6X1FzVg=";
 
   types-aiobotocore-voice-id =
-    buildTypesAiobotocorePackage "voice-id" "3.8.0"
-      "sha256-8CJ9xIl5fioWFFbQsM5tio0I+YHKYwxHyu+PwQWIZi0=";
+    buildTypesAiobotocorePackage "voice-id" "3.9.0"
+      "sha256-/llxt93LmSNoS9wFkVrXWyU+Agz8QQKTkaytBKXh8gM=";
 
   types-aiobotocore-vpc-lattice =
-    buildTypesAiobotocorePackage "vpc-lattice" "3.8.0"
-      "sha256-AS2+zlRaFYuNccjqJtrm1nbOWjLvOV6ebEd0KVowVd8=";
+    buildTypesAiobotocorePackage "vpc-lattice" "3.9.0"
+      "sha256-ETU01KBhnNRGxXtwpo3Kr9Z4myI1r1nBxOKY14bhAMU=";
 
   types-aiobotocore-waf =
-    buildTypesAiobotocorePackage "waf" "3.8.0"
-      "sha256-/uqK6vPLwkzvFex65viLJsjBHhOwoObw14D6nDRYG/k=";
+    buildTypesAiobotocorePackage "waf" "3.9.0"
+      "sha256-LrKHK6UMzgwOgyvHp3iyZ9AyHx4roMQFHA66grCSVMg=";
 
   types-aiobotocore-waf-regional =
-    buildTypesAiobotocorePackage "waf-regional" "3.8.0"
-      "sha256-WSye8Luy3Ka3q0VIkJeb0CQDMACsbeQg1cNI4mhSsxU=";
+    buildTypesAiobotocorePackage "waf-regional" "3.9.0"
+      "sha256-kIXenyn3J8V/n72xNNWBGWvY+UFkFnn+Cu+DBcUrKTU=";
 
   types-aiobotocore-wafv2 =
-    buildTypesAiobotocorePackage "wafv2" "3.8.0"
-      "sha256-w/q1rs8RydoPVuvH1JnJ5v+yhRjLEktCxrCfm0vipjY=";
+    buildTypesAiobotocorePackage "wafv2" "3.9.0"
+      "sha256-PVFxsO8sW3H0MazRDpdlK2jPVWFOLo4aEPRpeFTqVGg=";
 
   types-aiobotocore-wellarchitected =
-    buildTypesAiobotocorePackage "wellarchitected" "3.8.0"
-      "sha256-obED8QWKS/GYlahstqD35Xa1GZJDwvRBnDuu4t4RolQ=";
+    buildTypesAiobotocorePackage "wellarchitected" "3.9.0"
+      "sha256-XmyfafRc7VfI0NUhNZohPjR5vxXp0wBmIIM69Hd2IgU=";
 
   types-aiobotocore-wisdom =
-    buildTypesAiobotocorePackage "wisdom" "3.8.0"
-      "sha256-WYddHMQ926qOq3uC2NbJqIxvTUqQc9K6/Q/6yExXofY=";
+    buildTypesAiobotocorePackage "wisdom" "3.9.0"
+      "sha256-kUi3/E8H1qnneVoLdkZpDfdSKl4SFIbe22prC5Ci6qc=";
 
   types-aiobotocore-workdocs =
-    buildTypesAiobotocorePackage "workdocs" "3.8.0"
-      "sha256-HFX9gJ/e+Fay413zlroZuB+6QXlF47iSh3ig3o9iIDE=";
+    buildTypesAiobotocorePackage "workdocs" "3.9.0"
+      "sha256-3aAReEtcMYCkiFLqFvInJ7qEiEJafeWlgHnr3esZY4Q=";
 
   types-aiobotocore-worklink =
     buildTypesAiobotocorePackage "worklink" "2.15.1"
       "sha256-VvuxiybvGaehPqyVUYGO1bbVSQ0OYgk6LbzgoKLHF2c=";
 
   types-aiobotocore-workmail =
-    buildTypesAiobotocorePackage "workmail" "3.8.0"
-      "sha256-sI+SvwTATHYr5IDem+i866tLgbNMP8VrWu16KPcVCfY=";
+    buildTypesAiobotocorePackage "workmail" "3.9.0"
+      "sha256-l6L6qYt6JlcPmyX9mYvWtxkK9cvXzXADzADN1pHNNZI=";
 
   types-aiobotocore-workmailmessageflow =
-    buildTypesAiobotocorePackage "workmailmessageflow" "3.8.0"
-      "sha256-yj6tbGemI+hxc/R/OkEtVJyDFaLZFUaA3MKaGHXLyfs=";
+    buildTypesAiobotocorePackage "workmailmessageflow" "3.9.0"
+      "sha256-Q0x54t2k7bUUdycuFMGOZaDa1flG0Kro5qMtS/Iizw4=";
 
   types-aiobotocore-workspaces =
-    buildTypesAiobotocorePackage "workspaces" "3.8.0"
-      "sha256-6T/dUHKa+MtgcY/G34jbtgqLEgu+g3wvgOj/atfMRc0=";
+    buildTypesAiobotocorePackage "workspaces" "3.9.0"
+      "sha256-v9W86Yk7FBb6DmkbvZ7PFVmvqUmU9cVH3hWbfHALh2o=";
 
   types-aiobotocore-workspaces-web =
-    buildTypesAiobotocorePackage "workspaces-web" "3.8.0"
-      "sha256-qN/e24/cufnOIzI9o4Mqfr6jylEIBmghVz6zftzwp+k=";
+    buildTypesAiobotocorePackage "workspaces-web" "3.9.0"
+      "sha256-NUqPEMwI7sNWj8e8pvAwWXkkPDEPIfUF5AfiGI1GUj8=";
 
   types-aiobotocore-xray =
-    buildTypesAiobotocorePackage "xray" "3.8.0"
-      "sha256-QpfiMYudHgjgJUWsqBxzghNiojH6VZEOa7DgpPk7vPk=";
+    buildTypesAiobotocorePackage "xray" "3.9.0"
+      "sha256-GVqfY6AHFBnzHtv89eSSYJrvLr2iUguJJijm7WVQkRQ=";
 }
