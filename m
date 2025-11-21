From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] python312Packages.mypy-boto3-*: updates
Date: Fri, 21 Nov 2025 16:21:26 +0000
Message-ID: <463790.c3563754305@nixpkgs.nixlore.dev>
In-Reply-To: <463790@nixpkgs.nixlore.dev>
References: <463790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463790#issuecomment-3563754305
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463790`
Commit: `fc1499b09b0778b8147d33a12c02949b3b768686`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 112 packages built:

- python312Packages.boto3-stubs
- python312Packages.boto3-stubs.dist
- python312Packages.mypy-boto3-autoscaling
- python312Packages.mypy-boto3-autoscaling.dist
- python312Packages.mypy-boto3-braket
- python312Packages.mypy-boto3-braket.dist
- python312Packages.mypy-boto3-budgets
- python312Packages.mypy-boto3-budgets.dist
- python312Packages.mypy-boto3-cloudfront
- python312Packages.mypy-boto3-cloudfront.dist
- python312Packages.mypy-boto3-cloudtrail
- python312Packages.mypy-boto3-cloudtrail.dist
- python312Packages.mypy-boto3-connect
- python312Packages.mypy-boto3-connect.dist
- python312Packages.mypy-boto3-datasync
- python312Packages.mypy-boto3-datasync.dist
- python312Packages.mypy-boto3-devicefarm
- python312Packages.mypy-boto3-devicefarm.dist
- python312Packages.mypy-boto3-dms
- python312Packages.mypy-boto3-dms.dist
- python312Packages.mypy-boto3-ec2
- python312Packages.mypy-boto3-ec2.dist
- python312Packages.mypy-boto3-ecs
- python312Packages.mypy-boto3-ecs.dist
- python312Packages.mypy-boto3-elbv2
- python312Packages.mypy-boto3-elbv2.dist
- python312Packages.mypy-boto3-emr
- python312Packages.mypy-boto3-emr.dist
- python312Packages.mypy-boto3-glue
- python312Packages.mypy-boto3-glue.dist
- python312Packages.mypy-boto3-imagebuilder
- python312Packages.mypy-boto3-imagebuilder.dist
- python312Packages.mypy-boto3-kinesis
- python312Packages.mypy-boto3-kinesis.dist
- python312Packages.mypy-boto3-lakeformation
- python312Packages.mypy-boto3-lakeformation.dist
- python312Packages.mypy-boto3-license-manager
- python312Packages.mypy-boto3-license-manager.dist
- python312Packages.mypy-boto3-networkmanager
- python312Packages.mypy-boto3-networkmanager.dist
- python312Packages.mypy-boto3-organizations
- python312Packages.mypy-boto3-organizations.dist
- python312Packages.mypy-boto3-quicksight
- python312Packages.mypy-boto3-quicksight.dist
- python312Packages.mypy-boto3-rbin
- python312Packages.mypy-boto3-rbin.dist
- python312Packages.mypy-boto3-rds
- python312Packages.mypy-boto3-rds.dist
- python312Packages.mypy-boto3-redshift-data
- python312Packages.mypy-boto3-redshift-data.dist
- python312Packages.mypy-boto3-s3
- python312Packages.mypy-boto3-s3.dist
- python312Packages.mypy-boto3-sagemaker
- python312Packages.mypy-boto3-sagemaker.dist
- python312Packages.mypy-boto3-securityhub
- python312Packages.mypy-boto3-securityhub.dist
- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.mypy-boto3-autoscaling
- python313Packages.mypy-boto3-autoscaling.dist
- python313Packages.mypy-boto3-braket
- python313Packages.mypy-boto3-braket.dist
- python313Packages.mypy-boto3-budgets
- python313Packages.mypy-boto3-budgets.dist
- python313Packages.mypy-boto3-cloudfront
- python313Packages.mypy-boto3-cloudfront.dist
- python313Packages.mypy-boto3-cloudtrail
- python313Packages.mypy-boto3-cloudtrail.dist
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-connect.dist
- python313Packages.mypy-boto3-datasync
- python313Packages.mypy-boto3-datasync.dist
- python313Packages.mypy-boto3-devicefarm
- python313Packages.mypy-boto3-devicefarm.dist
- python313Packages.mypy-boto3-dms
- python313Packages.mypy-boto3-dms.dist
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-ec2.dist
- python313Packages.mypy-boto3-ecs
- python313Packages.mypy-boto3-ecs.dist
- python313Packages.mypy-boto3-elbv2
- python313Packages.mypy-boto3-elbv2.dist
- python313Packages.mypy-boto3-emr
- python313Packages.mypy-boto3-emr.dist
- python313Packages.mypy-boto3-glue
- python313Packages.mypy-boto3-glue.dist
- python313Packages.mypy-boto3-imagebuilder
- python313Packages.mypy-boto3-imagebuilder.dist
- python313Packages.mypy-boto3-kinesis
- python313Packages.mypy-boto3-kinesis.dist
- python313Packages.mypy-boto3-lakeformation
- python313Packages.mypy-boto3-lakeformation.dist
- python313Packages.mypy-boto3-license-manager
- python313Packages.mypy-boto3-license-manager.dist
- python313Packages.mypy-boto3-networkmanager
- python313Packages.mypy-boto3-networkmanager.dist
- python313Packages.mypy-boto3-organizations
- python313Packages.mypy-boto3-organizations.dist
- python313Packages.mypy-boto3-quicksight
- python313Packages.mypy-boto3-quicksight.dist
- python313Packages.mypy-boto3-rbin
- python313Packages.mypy-boto3-rbin.dist
- python313Packages.mypy-boto3-rds
- python313Packages.mypy-boto3-rds.dist
- python313Packages.mypy-boto3-redshift-data
- python313Packages.mypy-boto3-redshift-data.dist
- python313Packages.mypy-boto3-s3
- python313Packages.mypy-boto3-s3.dist
- python313Packages.mypy-boto3-sagemaker
- python313Packages.mypy-boto3-sagemaker.dist
- python313Packages.mypy-boto3-securityhub
- python313Packages.mypy-boto3-securityhub.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>adding &#x27;samcli/vendor/serverlessrepo/publish.py&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/METADATA&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/WHEEL&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/entry_points.txt&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/top_level.txt&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built aws_sam_cli-1.143.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aws_sam_cli-1.143.0...OK
Repacking wheel as ./aws_sam_cli-1.143.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aws_sam_cli-1.143.0-py3-none-any.whl
  - click==8.1.8 not satisfied by version 8.2.1
  - aws-lambda-builders==1.57.0 not satisfied by version 1.58.0</pre>
