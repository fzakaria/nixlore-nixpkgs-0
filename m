From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python313Pakcages.types-aiobotocore-dsql: init at 2.25.2
Date: Sat, 22 Nov 2025 16:46:43 +0000
Message-ID: <464043.patch.04ed791826ac@nixpkgs.nixlore.dev>
In-Reply-To: <464043@nixpkgs.nixlore.dev>
References: <464043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464043/commits/04ed791826acd48330b09a9bfbeb5f1de0ca03f7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-aiobotocore/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/types-aiobotocore/update.sh b/pkgs/development/python-modules/types-aiobotocore/update.sh
index b1afe5f794d9..7812924ce810 100755
--- a/pkgs/development/python-modules/types-aiobotocore/update.sh
+++ b/pkgs/development/python-modules/types-aiobotocore/update.sh
@@ -109,6 +109,7 @@ packages=(
   types-aiobotocore-docdb-elastic
   types-aiobotocore-drs
   types-aiobotocore-ds
+  types-aiobotocore-dsql
   types-aiobotocore-dynamodb
   types-aiobotocore-dynamodbstreams
   types-aiobotocore-ebs
