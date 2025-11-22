From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python312Packages.mypy-boto3-*: updates
Date: Sat, 22 Nov 2025 14:37:51 +0000
Message-ID: <463983.c3566764268@nixpkgs.nixlore.dev>
In-Reply-To: <463983@nixpkgs.nixlore.dev>
References: <463983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463983#issuecomment-3566764268
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463983`
Commit: `ebb6a3f50b16f00b6451a6236a5c23ed09de82ec`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 108 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.botocore-stubs
- python312Packages.botocore-stubs.dist
- python312Packages.mypy-boto3-apigateway
- python312Packages.mypy-boto3-apigateway.dist
- python312Packages.mypy-boto3-athena
- python312Packages.mypy-boto3-athena.dist
- python312Packages.mypy-boto3-cloudformation
- python312Packages.mypy-boto3-cloudformation.dist
- python312Packages.mypy-boto3-connect
- python312Packages.mypy-boto3-connect.dist
- python312Packages.mypy-boto3-controltower
- python312Packages.mypy-boto3-controltower.dist
- python312Packages.mypy-boto3-ec2
- python312Packages.mypy-boto3-ec2.dist
- python312Packages.mypy-boto3-ecr
- python312Packages.mypy-boto3-ecr.dist
- python312Packages.mypy-boto3-eks
- python312Packages.mypy-boto3-eks.dist
- python312Packages.mypy-boto3-elbv2
- python312Packages.mypy-boto3-elbv2.dist
- python312Packages.mypy-boto3-kinesisvideo
- python312Packages.mypy-boto3-kinesisvideo.dist
- python312Packages.mypy-boto3-kms
- python312Packages.mypy-boto3-kms.dist
- python312Packages.mypy-boto3-lambda
- python312Packages.mypy-boto3-lambda.dist
- python312Packages.mypy-boto3-lexv2-models
- python312Packages.mypy-boto3-lexv2-models.dist
- python312Packages.mypy-boto3-marketplace-entitlement
- python312Packages.mypy-boto3-marketplace-entitlement.dist
- python312Packages.mypy-boto3-mediapackagev2
- python312Packages.mypy-boto3-mediapackagev2.dist
- python312Packages.mypy-boto3-meteringmarketplace
- python312Packages.mypy-boto3-meteringmarketplace.dist
- python312Packages.mypy-boto3-organizations
- python312Packages.mypy-boto3-organizations.dist
- python312Packages.mypy-boto3-quicksight
- python312Packages.mypy-boto3-quicksight.dist
- python312Packages.mypy-boto3-rds
- python312Packages.mypy-boto3-rds.dist
- python312Packages.mypy-boto3-redshift
- python312Packages.mypy-boto3-redshift-serverless
- python312Packages.mypy-boto3-redshift-serverless.dist
- python312Packages.mypy-boto3-redshift.dist
- python312Packages.mypy-boto3-sagemaker
- python312Packages.mypy-boto3-sagemaker.dist
- python312Packages.mypy-boto3-sesv2
- python312Packages.mypy-boto3-sesv2.dist
- python312Packages.mypy-boto3-transfer
- python312Packages.mypy-boto3-transfer.dist
- python312Packages.types-aiobotocore
- python312Packages.types-aiobotocore.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.mypy-boto3-apigateway
- python313Packages.mypy-boto3-apigateway.dist
- python313Packages.mypy-boto3-athena
- python313Packages.mypy-boto3-athena.dist
- python313Packages.mypy-boto3-cloudformation
- python313Packages.mypy-boto3-cloudformation.dist
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-connect.dist
- python313Packages.mypy-boto3-controltower
- python313Packages.mypy-boto3-controltower.dist
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-ec2.dist
- python313Packages.mypy-boto3-ecr
- python313Packages.mypy-boto3-ecr.dist
- python313Packages.mypy-boto3-eks
- python313Packages.mypy-boto3-eks.dist
- python313Packages.mypy-boto3-elbv2
- python313Packages.mypy-boto3-elbv2.dist
- python313Packages.mypy-boto3-kinesisvideo
- python313Packages.mypy-boto3-kinesisvideo.dist
- python313Packages.mypy-boto3-kms
- python313Packages.mypy-boto3-kms.dist
- python313Packages.mypy-boto3-lambda
- python313Packages.mypy-boto3-lambda.dist
- python313Packages.mypy-boto3-lexv2-models
- python313Packages.mypy-boto3-lexv2-models.dist
- python313Packages.mypy-boto3-marketplace-entitlement
- python313Packages.mypy-boto3-marketplace-entitlement.dist
- python313Packages.mypy-boto3-mediapackagev2
- python313Packages.mypy-boto3-mediapackagev2.dist
- python313Packages.mypy-boto3-meteringmarketplace
- python313Packages.mypy-boto3-meteringmarketplace.dist
- python313Packages.mypy-boto3-organizations
- python313Packages.mypy-boto3-organizations.dist
- python313Packages.mypy-boto3-quicksight
- python313Packages.mypy-boto3-quicksight.dist
- python313Packages.mypy-boto3-rds
- python313Packages.mypy-boto3-rds.dist
- python313Packages.mypy-boto3-redshift
- python313Packages.mypy-boto3-redshift-serverless
- python313Packages.mypy-boto3-redshift-serverless.dist
- python313Packages.mypy-boto3-redshift.dist
- python313Packages.mypy-boto3-sagemaker
- python313Packages.mypy-boto3-sagemaker.dist
- python313Packages.mypy-boto3-sesv2
- python313Packages.mypy-boto3-sesv2.dist
- python313Packages.mypy-boto3-transfer
- python313Packages.mypy-boto3-transfer.dist
- python313Packages.types-aiobotocore
- python313Packages.types-aiobotocore.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>adding 'samcli/vendor/serverlessrepo/publish.py'
adding 'aws_sam_cli-1.143.0.dist-info/METADATA'
adding 'aws_sam_cli-1.143.0.dist-info/WHEEL'
adding 'aws_sam_cli-1.143.0.dist-info/entry_points.txt'
adding 'aws_sam_cli-1.143.0.dist-info/top_level.txt'
adding 'aws_sam_cli-1.143.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built aws_sam_cli-1.143.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aws_sam_cli-1.143.0...OK
Repacking wheel as ./aws_sam_cli-1.143.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aws_sam_cli-1.143.0-py3-none-any.whl
  - click==8.1.8 not satisfied by version 8.2.1
  - aws-lambda-builders==1.57.0 not satisfied by version 1.58.0</pre>
