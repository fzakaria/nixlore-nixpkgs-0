From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cfn-lint: disable tests that fail
Date: Tue, 16 Jun 2026 18:37:07 +0000
Message-ID: <532345.c4722102541@nixpkgs.nixlore.dev>
In-Reply-To: <532345@nixpkgs.nixlore.dev>
References: <532345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532345#issuecomment-4722102541
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532345`
Commit: `c4b226a5e732cfabfc9fee3dd0384afecfe9d607`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.kserve

  :x: 2 packages failed to build:

- aws-sam-cli
- mcp-nixos

  :white_check_mark: 460 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- browsr
- datatrove
- dvc-with-remotes
- exegol
- ha-mcp
- instawow
- libretranslate (python313Packages.libretranslate)
- newelle
- ome_zarr (python313Packages.ome-zarr)
- oterm
- prefect (python313Packages.prefect)
- python313Packages.aioboto3
- python313Packages.aiobotocore
- python313Packages.aiohttp-client-cache
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.bpemb
- python313Packages.cfn-lint
- python313Packages.cltk
- python313Packages.daft
- python313Packages.dbt-snowflake
- python313Packages.dvc-s3
- python313Packages.fastai
- python313Packages.fastmcp
- python313Packages.fuzzytm
- python313Packages.gensim
- python313Packages.karton-asciimagic
- python313Packages.karton-autoit-ripper
- python313Packages.karton-classifier
- python313Packages.karton-config-extractor
- python313Packages.karton-core
- python313Packages.karton-dashboard
- python313Packages.karton-mwdb-reporter
- python313Packages.karton-yaramatcher
- python313Packages.kokoro
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.natasha
- python313Packages.navec
- python313Packages.nice-go
- python313Packages.pins
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python313Packages.pyiceberg
- python313Packages.s3fs
- python313Packages.slovnet
- python313Packages.smart-open
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snowflake-connector-python
- python313Packages.snowflake-core
- python313Packages.snowflake-sqlalchemy
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.storage3
- python313Packages.supabase
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.translatehtml
- python313Packages.types-aiobotocore-accessanalyzer
- python313Packages.types-aiobotocore-account
- python313Packages.types-aiobotocore-acm
- python313Packages.types-aiobotocore-acm-pca
- python313Packages.types-aiobotocore-aiops
- python313Packages.types-aiobotocore-alexaforbusiness
- python313Packages.types-aiobotocore-amp
- python313Packages.types-aiobotocore-amplify
- python313Packages.types-aiobotocore-amplifybackend
- python313Packages.types-aiobotocore-amplifyuibuilder
- python313Packages.types-aiobotocore-apigateway
- python313Packages.types-aiobotocore-apigatewaymanagementapi
- python313Packages.types-aiobotocore-apigatewayv2
- python313Packages.types-aiobotocore-appconfig
- python313Packages.types-aiobotocore-appconfigdata
- python313Packages.types-aiobotocore-appfabric
- python313Packages.types-aiobotocore-appflow
- python313Packages.types-aiobotocore-appintegrations
- python313Packages.types-aiobotocore-application-autoscaling
- python313Packages.types-aiobotocore-application-insights
- python313Packages.types-aiobotocore-applicationcostprofiler
- python313Packages.types-aiobotocore-appmesh
- python313Packages.types-aiobotocore-apprunner
- python313Packages.types-aiobotocore-appstream
- python313Packages.types-aiobotocore-appsync
- python313Packages.types-aiobotocore-arc-zonal-shift
- python313Packages.types-aiobotocore-athena
- python313Packages.types-aiobotocore-auditmanager
- python313Packages.types-aiobotocore-autoscaling
- python313Packages.types-aiobotocore-autoscaling-plans
- python313Packages.types-aiobotocore-backup
- python313Packages.types-aiobotocore-backup-gateway
- python313Packages.types-aiobotocore-backupstorage
- python313Packages.types-aiobotocore-batch
- python313Packages.types-aiobotocore-billingconductor
- python313Packages.types-aiobotocore-braket
- python313Packages.types-aiobotocore-budgets
- python313Packages.types-aiobotocore-ce
- python313Packages.types-aiobotocore-chime
- python313Packages.types-aiobotocore-chime-sdk-identity
- python313Packages.types-aiobotocore-chime-sdk-media-pipelines
- python313Packages.types-aiobotocore-chime-sdk-meetings
- python313Packages.types-aiobotocore-chime-sdk-messaging
- python313Packages.types-aiobotocore-chime-sdk-voice
- python313Packages.types-aiobotocore-cleanrooms
- python313Packages.types-aiobotocore-cloud9
- python313Packages.types-aiobotocore-cloudcontrol
- python313Packages.types-aiobotocore-clouddirectory
- python313Packages.types-aiobotocore-cloudformation
- python313Packages.types-aiobotocore-cloudfront
- python313Packages.types-aiobotocore-cloudhsm
- python313Packages.types-aiobotocore-cloudhsmv2
- python313Packages.types-aiobotocore-cloudsearch
- python313Packages.types-aiobotocore-cloudsearchdomain
- python313Packages.types-aiobotocore-cloudtrail
- python313Packages.types-aiobotocore-cloudtrail-data
- python313Packages.types-aiobotocore-cloudwatch
- python313Packages.types-aiobotocore-codeartifact
- python313Packages.types-aiobotocore-codebuild
- python313Packages.types-aiobotocore-codecatalyst
- python313Packages.types-aiobotocore-codecommit
- python313Packages.types-aiobotocore-codeconnections
- python313Packages.types-aiobotocore-codedeploy
- python313Packages.types-aiobotocore-codeguru-reviewer
- python313Packages.types-aiobotocore-codeguru-security
- python313Packages.types-aiobotocore-codeguruprofiler
- python313Packages.types-aiobotocore-codepipeline
- python313Packages.types-aiobotocore-codestar
- python313Packages.types-aiobotocore-codestar-connections
- python313Packages.types-aiobotocore-codestar-notifications
- python313Packages.types-aiobotocore-cognito-identity
- python313Packages.types-aiobotocore-cognito-idp
- python313Packages.types-aiobotocore-cognito-sync
- python313Packages.types-aiobotocore-comprehend
- python313Packages.types-aiobotocore-comprehendmedical
- python313Packages.types-aiobotocore-compute-optimizer
- python313Packages.types-aiobotocore-config
- python313Packages.types-aiobotocore-connect
- python313Packages.types-aiobotocore-connect-contact-lens
- python313Packages.types-aiobotocore-connectcampaigns
- python313Packages.types-aiobotocore-connectcases
- python313Packages.types-aiobotocore-connectparticipant
- python313Packages.types-aiobotocore-controltower
- python313Packages.types-aiobotocore-cur
- python313Packages.types-aiobotocore-customer-profiles
- python313Packages.types-aiobotocore-databrew
- python313Packages.types-aiobotocore-dataexchange
- python313Packages.types-aiobotocore-datapipeline
- python313Packages.types-aiobotocore-datasync
- python313Packages.types-aiobotocore-dax
- python313Packages.types-aiobotocore-detective
- python313Packages.types-aiobotocore-devicefarm
- python313Packages.types-aiobotocore-devops-guru
- python313Packages.types-aiobotocore-directconnect
- python313Packages.types-aiobotocore-discovery
- python313Packages.types-aiobotocore-dlm
- python313Packages.types-aiobotocore-dms
- python313Packages.types-aiobotocore-docdb
- python313Packages.types-aiobotocore-docdb-elastic
- python313Packages.types-aiobotocore-drs
- python313Packages.types-aiobotocore-ds
- python313Packages.types-aiobotocore-dynamodb
- python313Packages.types-aiobotocore-dynamodbstreams
- python313Packages.types-aiobotocore-ebs
- python313Packages.types-aiobotocore-ec2
- python313Packages.types-aiobotocore-ec2-instance-connect
- python313Packages.types-aiobotocore-ecr
- python313Packages.types-aiobotocore-ecr-public
- python313Packages.types-aiobotocore-ecs
- python313Packages.types-aiobotocore-efs
- python313Packages.types-aiobotocore-eks
- python313Packages.types-aiobotocore-elastic-inference
- python313Packages.types-aiobotocore-elasticache
- python313Packages.types-aiobotocore-elasticbeanstalk
- python313Packages.types-aiobotocore-elastictranscoder
- python313Packages.types-aiobotocore-elb
- python313Packages.types-aiobotocore-elbv2
- python313Packages.types-aiobotocore-emr
- python313Packages.types-aiobotocore-emr-containers
- python313Packages.types-aiobotocore-emr-serverless
- python313Packages.types-aiobotocore-entityresolution
- python313Packages.types-aiobotocore-es
- python313Packages.types-aiobotocore-events
- python313Packages.types-aiobotocore-evidently
- python313Packages.types-aiobotocore-finspace
- python313Packages.types-aiobotocore-finspace-data
- python313Packages.types-aiobotocore-firehose
- python313Packages.types-aiobotocore-fis
- python313Packages.types-aiobotocore-fms
- python313Packages.types-aiobotocore-forecast
- python313Packages.types-aiobotocore-forecastquery
- python313Packages.types-aiobotocore-frauddetector
- python313Packages.types-aiobotocore-freetier
- python313Packages.types-aiobotocore-fsx
- python313Packages.types-aiobotocore-gamelift
- python313Packages.types-aiobotocore-gamesparks
- python313Packages.types-aiobotocore-glacier
- python313Packages.types-aiobotocore-globalaccelerator
- python313Packages.types-aiobotocore-glue
- python313Packages.types-aiobotocore-grafana
- python313Packages.types-aiobotocore-greengrass
- python313Packages.types-aiobotocore-greengrassv2
- python313Packages.types-aiobotocore-groundstation
- python313Packages.types-aiobotocore-guardduty
- python313Packages.types-aiobotocore-health
- python313Packages.types-aiobotocore-healthlake
- python313Packages.types-aiobotocore-honeycode
- python313Packages.types-aiobotocore-iam
- python313Packages.types-aiobotocore-identitystore
- python313Packages.types-aiobotocore-imagebuilder
- python313Packages.types-aiobotocore-importexport
- python313Packages.types-aiobotocore-inspector
- python313Packages.types-aiobotocore-inspector2
- python313Packages.types-aiobotocore-internetmonitor
- python313Packages.types-aiobotocore-iot
- python313Packages.types-aiobotocore-iot-data
- python313Packages.types-aiobotocore-iot-jobs-data
- python313Packages.types-aiobotocore-iot-roborunner
- python313Packages.types-aiobotocore-iot1click-devices
- python313Packages.types-aiobotocore-iot1click-projects
- python313Packages.types-aiobotocore-iotanalytics
- python313Packages.types-aiobotocore-iotdeviceadvisor
- python313Packages.types-aiobotocore-iotevents
- python313Packages.types-aiobotocore-iotevents-data
- python313Packages.types-aiobotocore-iotfleethub
- python313Packages.types-aiobotocore-iotfleetwise
- python313Packages.types-aiobotocore-iotsecuretunneling
- python313Packages.types-aiobotocore-iotsitewise
- python313Packages.types-aiobotocore-iotthingsgraph
- python313Packages.types-aiobotocore-iottwinmaker
- python313Packages.types-aiobotocore-iotwireless
- python313Packages.types-aiobotocore-ivs
- python313Packages.types-aiobotocore-ivs-realtime
- python313Packages.types-aiobotocore-ivschat
- python313Packages.types-aiobotocore-kafka
- python313Packages.types-aiobotocore-kafkaconnect
- python313Packages.types-aiobotocore-kendra
- python313Packages.types-aiobotocore-kendra-ranking
- python313Packages.types-aiobotocore-keyspaces
- python313Packages.types-aiobotocore-kinesis
- python313Packages.types-aiobotocore-kinesis-video-archived-media
- python313Packages.types-aiobotocore-kinesis-video-media
- python313Packages.types-aiobotocore-kinesis-video-signaling
- python313Packages.types-aiobotocore-kinesis-video-webrtc-storage
- python313Packages.types-aiobotocore-kinesisanalytics
- python313Packages.types-aiobotocore-kinesisanalyticsv2
- python313Packages.types-aiobotocore-kinesisvideo
- python313Packages.types-aiobotocore-kms
- python313Packages.types-aiobotocore-lakeformation
- python313Packages.types-aiobotocore-lambda
- python313Packages.types-aiobotocore-lex-models
- python313Packages.types-aiobotocore-lex-runtime
- python313Packages.types-aiobotocore-lexv2-models
- python313Packages.types-aiobotocore-lexv2-runtime
- python313Packages.types-aiobotocore-license-manager
- python313Packages.types-aiobotocore-license-manager-linux-subscriptions
- python313Packages.types-aiobotocore-license-manager-user-subscriptions
- python313Packages.types-aiobotocore-lightsail
- python313Packages.types-aiobotocore-location
- python313Packages.types-aiobotocore-logs
- python313Packages.types-aiobotocore-lookoutequipment
- python313Packages.types-aiobotocore-lookoutmetrics
- python313Packages.types-aiobotocore-lookoutvision
- python313Packages.types-aiobotocore-m2
- python313Packages.types-aiobotocore-machinelearning
- python313Packages.types-aiobotocore-macie
- python313Packages.types-aiobotocore-macie2
- python313Packages.types-aiobotocore-managedblockchain
- python313Packages.types-aiobotocore-managedblockchain-query
- python313Packages.types-aiobotocore-marketplace-catalog
- python313Packages.types-aiobotocore-marketplace-entitlement
- python313Packages.types-aiobotocore-marketplacecommerceanalytics
- python313Packages.types-aiobotocore-mediaconnect
- python313Packages.types-aiobotocore-mediaconvert
- python313Packages.types-aiobotocore-medialive
- python313Packages.types-aiobotocore-mediapackage
- python313Packages.types-aiobotocore-mediapackage-vod
- python313Packages.types-aiobotocore-mediapackagev2
- python313Packages.types-aiobotocore-mediastore
- python313Packages.types-aiobotocore-mediastore-data
- python313Packages.types-aiobotocore-mediatailor
- python313Packages.types-aiobotocore-medical-imaging
- python313Packages.types-aiobotocore-memorydb
- python313Packages.types-aiobotocore-meteringmarketplace
- python313Packages.types-aiobotocore-mgh
- python313Packages.types-aiobotocore-mgn
- python313Packages.types-aiobotocore-migration-hub-refactor-spaces
- python313Packages.types-aiobotocore-migrationhub-config
- python313Packages.types-aiobotocore-migrationhuborchestrator
- python313Packages.types-aiobotocore-migrationhubstrategy
- python313Packages.types-aiobotocore-mobile
- python313Packages.types-aiobotocore-mq
- python313Packages.types-aiobotocore-mturk
- python313Packages.types-aiobotocore-mwaa
- python313Packages.types-aiobotocore-neptune
- python313Packages.types-aiobotocore-network-firewall
- python313Packages.types-aiobotocore-networkmanager
- python313Packages.types-aiobotocore-networkmonitor
- python313Packages.types-aiobotocore-nimble
- python313Packages.types-aiobotocore-oam
- python313Packages.types-aiobotocore-omics
- python313Packages.types-aiobotocore-opensearch
- python313Packages.types-aiobotocore-opensearchserverless
- python313Packages.types-aiobotocore-opsworks
- python313Packages.types-aiobotocore-opsworkscm
- python313Packages.types-aiobotocore-organizations
- python313Packages.types-aiobotocore-osis
- python313Packages.types-aiobotocore-outposts
- python313Packages.types-aiobotocore-panorama
- python313Packages.types-aiobotocore-payment-cryptography
- python313Packages.types-aiobotocore-payment-cryptography-data
- python313Packages.types-aiobotocore-personalize
- python313Packages.types-aiobotocore-personalize-events
- python313Packages.types-aiobotocore-personalize-runtime
- python313Packages.types-aiobotocore-pi
- python313Packages.types-aiobotocore-pinpoint
- python313Packages.types-aiobotocore-pinpoint-email
- python313Packages.types-aiobotocore-pinpoint-sms-voice
- python313Packages.types-aiobotocore-pinpoint-sms-voice-v2
- python313Packages.types-aiobotocore-pipes
- python313Packages.types-aiobotocore-polly
- python313Packages.types-aiobotocore-pricing
- python313Packages.types-aiobotocore-privatenetworks
- python313Packages.types-aiobotocore-proton
- python313Packages.types-aiobotocore-qapps
- python313Packages.types-aiobotocore-qbusiness
- python313Packages.types-aiobotocore-qconnect
- python313Packages.types-aiobotocore-qldb
- python313Packages.types-aiobotocore-qldb-session
- python313Packages.types-aiobotocore-quicksight
- python313Packages.types-aiobotocore-ram
- python313Packages.types-aiobotocore-rbin
- python313Packages.types-aiobotocore-rds
- python313Packages.types-aiobotocore-rds-data
- python313Packages.types-aiobotocore-redshift
- python313Packages.types-aiobotocore-redshift-data
- python313Packages.types-aiobotocore-redshift-serverless
- python313Packages.types-aiobotocore-rekognition
- python313Packages.types-aiobotocore-resiliencehub
- python313Packages.types-aiobotocore-resource-explorer-2
- python313Packages.types-aiobotocore-resource-groups
- python313Packages.types-aiobotocore-resourcegroupstaggingapi
- python313Packages.types-aiobotocore-robomaker
- python313Packages.types-aiobotocore-rolesanywhere
- python313Packages.types-aiobotocore-route53
- python313Packages.types-aiobotocore-route53-recovery-cluster
- python313Packages.types-aiobotocore-route53-recovery-control-config
- python313Packages.types-aiobotocore-route53-recovery-readiness
- python313Packages.types-aiobotocore-route53domains
- python313Packages.types-aiobotocore-route53resolver
- python313Packages.types-aiobotocore-rum
- python313Packages.types-aiobotocore-s3
- python313Packages.types-aiobotocore-s3control
- python313Packages.types-aiobotocore-s3outposts
- python313Packages.types-aiobotocore-sagemaker
- python313Packages.types-aiobotocore-sagemaker-a2i-runtime
- python313Packages.types-aiobotocore-sagemaker-edge
- python313Packages.types-aiobotocore-sagemaker-featurestore-runtime
- python313Packages.types-aiobotocore-sagemaker-geospatial
- python313Packages.types-aiobotocore-sagemaker-metrics
- python313Packages.types-aiobotocore-sagemaker-runtime
- python313Packages.types-aiobotocore-savingsplans
- python313Packages.types-aiobotocore-scheduler
- python313Packages.types-aiobotocore-schemas
- python313Packages.types-aiobotocore-sdb
- python313Packages.types-aiobotocore-secretsmanager
- python313Packages.types-aiobotocore-securityhub
- python313Packages.types-aiobotocore-securitylake
- python313Packages.types-aiobotocore-serverlessrepo
- python313Packages.types-aiobotocore-service-quotas
- python313Packages.types-aiobotocore-servicecatalog
- python313Packages.types-aiobotocore-servicecatalog-appregistry
- python313Packages.types-aiobotocore-servicediscovery
- python313Packages.types-aiobotocore-ses
- python313Packages.types-aiobotocore-sesv2
- python313Packages.types-aiobotocore-shield
- python313Packages.types-aiobotocore-signer
- python313Packages.types-aiobotocore-simspaceweaver
- python313Packages.types-aiobotocore-sms
- python313Packages.types-aiobotocore-sms-voice
- python313Packages.types-aiobotocore-snow-device-management
- python313Packages.types-aiobotocore-snowball
- python313Packages.types-aiobotocore-sns
- python313Packages.types-aiobotocore-sqs
- python313Packages.types-aiobotocore-ssm
- python313Packages.types-aiobotocore-ssm-contacts
- python313Packages.types-aiobotocore-ssm-incidents
- python313Packages.types-aiobotocore-ssm-sap
- python313Packages.types-aiobotocore-sso
- python313Packages.types-aiobotocore-sso-admin
- python313Packages.types-aiobotocore-sso-oidc
- python313Packages.types-aiobotocore-stepfunctions
- python313Packages.types-aiobotocore-storagegateway
- python313Packages.types-aiobotocore-sts
- python313Packages.types-aiobotocore-support
- python313Packages.types-aiobotocore-support-app
- python313Packages.types-aiobotocore-swf
- python313Packages.types-aiobotocore-synthetics
- python313Packages.types-aiobotocore-textract
- python313Packages.types-aiobotocore-timestream-query
- python313Packages.types-aiobotocore-timestream-write
- python313Packages.types-aiobotocore-tnb
- python313Packages.types-aiobotocore-transcribe
- python313Packages.types-aiobotocore-transfer
- python313Packages.types-aiobotocore-translate
- python313Packages.types-aiobotocore-verifiedpermissions
- python313Packages.types-aiobotocore-voice-id
- python313Packages.types-aiobotocore-vpc-lattice
- python313Packages.types-aiobotocore-waf
- python313Packages.types-aiobotocore-waf-regional
- python313Packages.types-aiobotocore-wafv2
- python313Packages.types-aiobotocore-wellarchitected
- python313Packages.types-aiobotocore-wisdom
- python313Packages.types-aiobotocore-workdocs
- python313Packages.types-aiobotocore-worklink
- python313Packages.types-aiobotocore-workmail
- python313Packages.types-aiobotocore-workmailmessageflow
- python313Packages.types-aiobotocore-workspaces
- python313Packages.types-aiobotocore-workspaces-web
- python313Packages.types-aiobotocore-xray
- python313Packages.weasel
- snowflake-cli
- tts
- vscode-extensions.kddejong.vscode-cfn-lint

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.kserve

  :x: 1 package failed to build:

- python313Packages.daft

  :white_check_mark: 460 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- aws-sam-cli
- browsr
- datatrove
- dvc-with-remotes
- exegol
- ha-mcp
- instawow
- libretranslate (python313Packages.libretranslate)
- mcp-nixos
- newelle
- ome_zarr (python313Packages.ome-zarr)
- oterm
- prefect (python313Packages.prefect)
- python313Packages.aioboto3
- python313Packages.aiobotocore
- python313Packages.aiohttp-client-cache
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.bpemb
- python313Packages.cfn-lint
- python313Packages.cltk
- python313Packages.dbt-snowflake
- python313Packages.dvc-s3
- python313Packages.fastai
- python313Packages.fastmcp
- python313Packages.fuzzytm
- python313Packages.gensim
- python313Packages.karton-asciimagic
- python313Packages.karton-autoit-ripper
- python313Packages.karton-classifier
- python313Packages.karton-config-extractor
- python313Packages.karton-core
- python313Packages.karton-dashboard
- python313Packages.karton-mwdb-reporter
- python313Packages.karton-yaramatcher
- python313Packages.kokoro
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.natasha
- python313Packages.navec
- python313Packages.nice-go
- python313Packages.pins
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python313Packages.pyiceberg
- python313Packages.s3fs
- python313Packages.slovnet
- python313Packages.smart-open
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snowflake-connector-python
- python313Packages.snowflake-core
- python313Packages.snowflake-sqlalchemy
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.storage3
- python313Packages.supabase
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.translatehtml
- python313Packages.types-aiobotocore-accessanalyzer
- python313Packages.types-aiobotocore-account
- python313Packages.types-aiobotocore-acm
- python313Packages.types-aiobotocore-acm-pca
- python313Packages.types-aiobotocore-aiops
- python313Packages.types-aiobotocore-alexaforbusiness
- python313Packages.types-aiobotocore-amp
- python313Packages.types-aiobotocore-amplify
- python313Packages.types-aiobotocore-amplifybackend
- python313Packages.types-aiobotocore-amplifyuibuilder
- python313Packages.types-aiobotocore-apigateway
- python313Packages.types-aiobotocore-apigatewaymanagementapi
- python313Packages.types-aiobotocore-apigatewayv2
- python313Packages.types-aiobotocore-appconfig
- python313Packages.types-aiobotocore-appconfigdata
- python313Packages.types-aiobotocore-appfabric
- python313Packages.types-aiobotocore-appflow
- python313Packages.types-aiobotocore-appintegrations
- python313Packages.types-aiobotocore-application-autoscaling
- python313Packages.types-aiobotocore-application-insights
- python313Packages.types-aiobotocore-applicationcostprofiler
- python313Packages.types-aiobotocore-appmesh
- python313Packages.types-aiobotocore-apprunner
- python313Packages.types-aiobotocore-appstream
- python313Packages.types-aiobotocore-appsync
- python313Packages.types-aiobotocore-arc-zonal-shift
- python313Packages.types-aiobotocore-athena
- python313Packages.types-aiobotocore-auditmanager
- python313Packages.types-aiobotocore-autoscaling
- python313Packages.types-aiobotocore-autoscaling-plans
- python313Packages.types-aiobotocore-backup
- python313Packages.types-aiobotocore-backup-gateway
- python313Packages.types-aiobotocore-backupstorage
- python313Packages.types-aiobotocore-batch
- python313Packages.types-aiobotocore-billingconductor
- python313Packages.types-aiobotocore-braket
- python313Packages.types-aiobotocore-budgets
- python313Packages.types-aiobotocore-ce
- python313Packages.types-aiobotocore-chime
- python313Packages.types-aiobotocore-chime-sdk-identity
- python313Packages.types-aiobotocore-chime-sdk-media-pipelines
- python313Packages.types-aiobotocore-chime-sdk-meetings
- python313Packages.types-aiobotocore-chime-sdk-messaging
- python313Packages.types-aiobotocore-chime-sdk-voice
- python313Packages.types-aiobotocore-cleanrooms
- python313Packages.types-aiobotocore-cloud9
- python313Packages.types-aiobotocore-cloudcontrol
- python313Packages.types-aiobotocore-clouddirectory
- python313Packages.types-aiobotocore-cloudformation
- python313Packages.types-aiobotocore-cloudfront
- python313Packages.types-aiobotocore-cloudhsm
- python313Packages.types-aiobotocore-cloudhsmv2
- python313Packages.types-aiobotocore-cloudsearch
- python313Packages.types-aiobotocore-cloudsearchdomain
- python313Packages.types-aiobotocore-cloudtrail
- python313Packages.types-aiobotocore-cloudtrail-data
- python313Packages.types-aiobotocore-cloudwatch
- python313Packages.types-aiobotocore-codeartifact
- python313Packages.types-aiobotocore-codebuild
- python313Packages.types-aiobotocore-codecatalyst
- python313Packages.types-aiobotocore-codecommit
- python313Packages.types-aiobotocore-codeconnections
- python313Packages.types-aiobotocore-codedeploy
- python313Packages.types-aiobotocore-codeguru-reviewer
- python313Packages.types-aiobotocore-codeguru-security
- python313Packages.types-aiobotocore-codeguruprofiler
- python313Packages.types-aiobotocore-codepipeline
- python313Packages.types-aiobotocore-codestar
- python313Packages.types-aiobotocore-codestar-connections
- python313Packages.types-aiobotocore-codestar-notifications
- python313Packages.types-aiobotocore-cognito-identity
- python313Packages.types-aiobotocore-cognito-idp
- python313Packages.types-aiobotocore-cognito-sync
- python313Packages.types-aiobotocore-comprehend
- python313Packages.types-aiobotocore-comprehendmedical
- python313Packages.types-aiobotocore-compute-optimizer
- python313Packages.types-aiobotocore-config
- python313Packages.types-aiobotocore-connect
- python313Packages.types-aiobotocore-connect-contact-lens
- python313Packages.types-aiobotocore-connectcampaigns
- python313Packages.types-aiobotocore-connectcases
- python313Packages.types-aiobotocore-connectparticipant
- python313Packages.types-aiobotocore-controltower
- python313Packages.types-aiobotocore-cur
- python313Packages.types-aiobotocore-customer-profiles
- python313Packages.types-aiobotocore-databrew
- python313Packages.types-aiobotocore-dataexchange
- python313Packages.types-aiobotocore-datapipeline
- python313Packages.types-aiobotocore-datasync
- python313Packages.types-aiobotocore-dax
- python313Packages.types-aiobotocore-detective
- python313Packages.types-aiobotocore-devicefarm
- python313Packages.types-aiobotocore-devops-guru
- python313Packages.types-aiobotocore-directconnect
- python313Packages.types-aiobotocore-discovery
- python313Packages.types-aiobotocore-dlm
- python313Packages.types-aiobotocore-dms
- python313Packages.types-aiobotocore-docdb
- python313Packages.types-aiobotocore-docdb-elastic
- python313Packages.types-aiobotocore-drs
- python313Packages.types-aiobotocore-ds
- python313Packages.types-aiobotocore-dynamodb
- python313Packages.types-aiobotocore-dynamodbstreams
- python313Packages.types-aiobotocore-ebs
- python313Packages.types-aiobotocore-ec2
- python313Packages.types-aiobotocore-ec2-instance-connect
- python313Packages.types-aiobotocore-ecr
- python313Packages.types-aiobotocore-ecr-public
- python313Packages.types-aiobotocore-ecs
- python313Packages.types-aiobotocore-efs
- python313Packages.types-aiobotocore-eks
- python313Packages.types-aiobotocore-elastic-inference
- python313Packages.types-aiobotocore-elasticache
- python313Packages.types-aiobotocore-elasticbeanstalk
- python313Packages.types-aiobotocore-elastictranscoder
- python313Packages.types-aiobotocore-elb
- python313Packages.types-aiobotocore-elbv2
- python313Packages.types-aiobotocore-emr
- python313Packages.types-aiobotocore-emr-containers
- python313Packages.types-aiobotocore-emr-serverless
- python313Packages.types-aiobotocore-entityresolution
- python313Packages.types-aiobotocore-es
- python313Packages.types-aiobotocore-events
- python313Packages.types-aiobotocore-evidently
- python313Packages.types-aiobotocore-finspace
- python313Packages.types-aiobotocore-finspace-data
- python313Packages.types-aiobotocore-firehose
- python313Packages.types-aiobotocore-fis
- python313Packages.types-aiobotocore-fms
- python313Packages.types-aiobotocore-forecast
- python313Packages.types-aiobotocore-forecastquery
- python313Packages.types-aiobotocore-frauddetector
- python313Packages.types-aiobotocore-freetier
- python313Packages.types-aiobotocore-fsx
- python313Packages.types-aiobotocore-gamelift
- python313Packages.types-aiobotocore-gamesparks
- python313Packages.types-aiobotocore-glacier
- python313Packages.types-aiobotocore-globalaccelerator
- python313Packages.types-aiobotocore-glue
- python313Packages.types-aiobotocore-grafana
- python313Packages.types-aiobotocore-greengrass
- python313Packages.types-aiobotocore-greengrassv2
- python313Packages.types-aiobotocore-groundstation
- python313Packages.types-aiobotocore-guardduty
- python313Packages.types-aiobotocore-health
- python313Packages.types-aiobotocore-healthlake
- python313Packages.types-aiobotocore-honeycode
- python313Packages.types-aiobotocore-iam
- python313Packages.types-aiobotocore-identitystore
- python313Packages.types-aiobotocore-imagebuilder
- python313Packages.types-aiobotocore-importexport
- python313Packages.types-aiobotocore-inspector
- python313Packages.types-aiobotocore-inspector2
- python313Packages.types-aiobotocore-internetmonitor
- python313Packages.types-aiobotocore-iot
- python313Packages.types-aiobotocore-iot-data
- python313Packages.types-aiobotocore-iot-jobs-data
- python313Packages.types-aiobotocore-iot-roborunner
- python313Packages.types-aiobotocore-iot1click-devices
- python313Packages.types-aiobotocore-iot1click-projects
- python313Packages.types-aiobotocore-iotanalytics
- python313Packages.types-aiobotocore-iotdeviceadvisor
- python313Packages.types-aiobotocore-iotevents
- python313Packages.types-aiobotocore-iotevents-data
- python313Packages.types-aiobotocore-iotfleethub
- python313Packages.types-aiobotocore-iotfleetwise
- python313Packages.types-aiobotocore-iotsecuretunneling
- python313Packages.types-aiobotocore-iotsitewise
- python313Packages.types-aiobotocore-iotthingsgraph
- python313Packages.types-aiobotocore-iottwinmaker
- python313Packages.types-aiobotocore-iotwireless
- python313Packages.types-aiobotocore-ivs
- python313Packages.types-aiobotocore-ivs-realtime
- python313Packages.types-aiobotocore-ivschat
- python313Packages.types-aiobotocore-kafka
- python313Packages.types-aiobotocore-kafkaconnect
- python313Packages.types-aiobotocore-kendra
- python313Packages.types-aiobotocore-kendra-ranking
- python313Packages.types-aiobotocore-keyspaces
- python313Packages.types-aiobotocore-kinesis
- python313Packages.types-aiobotocore-kinesis-video-archived-media
- python313Packages.types-aiobotocore-kinesis-video-media
- python313Packages.types-aiobotocore-kinesis-video-signaling
- python313Packages.types-aiobotocore-kinesis-video-webrtc-storage
- python313Packages.types-aiobotocore-kinesisanalytics
- python313Packages.types-aiobotocore-kinesisanalyticsv2
- python313Packages.types-aiobotocore-kinesisvideo
- python313Packages.types-aiobotocore-kms
- python313Packages.types-aiobotocore-lakeformation
- python313Packages.types-aiobotocore-lambda
- python313Packages.types-aiobotocore-lex-models
- python313Packages.types-aiobotocore-lex-runtime
- python313Packages.types-aiobotocore-lexv2-models
- python313Packages.types-aiobotocore-lexv2-runtime
- python313Packages.types-aiobotocore-license-manager
- python313Packages.types-aiobotocore-license-manager-linux-subscriptions
- python313Packages.types-aiobotocore-license-manager-user-subscriptions
- python313Packages.types-aiobotocore-lightsail
- python313Packages.types-aiobotocore-location
- python313Packages.types-aiobotocore-logs
- python313Packages.types-aiobotocore-lookoutequipment
- python313Packages.types-aiobotocore-lookoutmetrics
- python313Packages.types-aiobotocore-lookoutvision
- python313Packages.types-aiobotocore-m2
- python313Packages.types-aiobotocore-machinelearning
- python313Packages.types-aiobotocore-macie
- python313Packages.types-aiobotocore-macie2
- python313Packages.types-aiobotocore-managedblockchain
- python313Packages.types-aiobotocore-managedblockchain-query
- python313Packages.types-aiobotocore-marketplace-catalog
- python313Packages.types-aiobotocore-marketplace-entitlement
- python313Packages.types-aiobotocore-marketplacecommerceanalytics
- python313Packages.types-aiobotocore-mediaconnect
- python313Packages.types-aiobotocore-mediaconvert
- python313Packages.types-aiobotocore-medialive
- python313Packages.types-aiobotocore-mediapackage
- python313Packages.types-aiobotocore-mediapackage-vod
- python313Packages.types-aiobotocore-mediapackagev2
- python313Packages.types-aiobotocore-mediastore
- python313Packages.types-aiobotocore-mediastore-data
- python313Packages.types-aiobotocore-mediatailor
- python313Packages.types-aiobotocore-medical-imaging
- python313Packages.types-aiobotocore-memorydb
- python313Packages.types-aiobotocore-meteringmarketplace
- python313Packages.types-aiobotocore-mgh
- python313Packages.types-aiobotocore-mgn
- python313Packages.types-aiobotocore-migration-hub-refactor-spaces
- python313Packages.types-aiobotocore-migrationhub-config
- python313Packages.types-aiobotocore-migrationhuborchestrator
- python313Packages.types-aiobotocore-migrationhubstrategy
- python313Packages.types-aiobotocore-mobile
- python313Packages.types-aiobotocore-mq
- python313Packages.types-aiobotocore-mturk
- python313Packages.types-aiobotocore-mwaa
- python313Packages.types-aiobotocore-neptune
- python313Packages.types-aiobotocore-network-firewall
- python313Packages.types-aiobotocore-networkmanager
- python313Packages.types-aiobotocore-networkmonitor
- python313Packages.types-aiobotocore-nimble
- python313Packages.types-aiobotocore-oam
- python313Packages.types-aiobotocore-omics
- python313Packages.types-aiobotocore-opensearch
- python313Packages.types-aiobotocore-opensearchserverless
- python313Packages.types-aiobotocore-opsworks
- python313Packages.types-aiobotocore-opsworkscm
- python313Packages.types-aiobotocore-organizations
- python313Packages.types-aiobotocore-osis
- python313Packages.types-aiobotocore-outposts
- python313Packages.types-aiobotocore-panorama
- python313Packages.types-aiobotocore-payment-cryptography
- python313Packages.types-aiobotocore-payment-cryptography-data
- python313Packages.types-aiobotocore-personalize
- python313Packages.types-aiobotocore-personalize-events
- python313Packages.types-aiobotocore-personalize-runtime
- python313Packages.types-aiobotocore-pi
- python313Packages.types-aiobotocore-pinpoint
- python313Packages.types-aiobotocore-pinpoint-email
- python313Packages.types-aiobotocore-pinpoint-sms-voice
- python313Packages.types-aiobotocore-pinpoint-sms-voice-v2
- python313Packages.types-aiobotocore-pipes
- python313Packages.types-aiobotocore-polly
- python313Packages.types-aiobotocore-pricing
- python313Packages.types-aiobotocore-privatenetworks
- python313Packages.types-aiobotocore-proton
- python313Packages.types-aiobotocore-qapps
- python313Packages.types-aiobotocore-qbusiness
- python313Packages.types-aiobotocore-qconnect
- python313Packages.types-aiobotocore-qldb
- python313Packages.types-aiobotocore-qldb-session
- python313Packages.types-aiobotocore-quicksight
- python313Packages.types-aiobotocore-ram
- python313Packages.types-aiobotocore-rbin
- python313Packages.types-aiobotocore-rds
- python313Packages.types-aiobotocore-rds-data
- python313Packages.types-aiobotocore-redshift
- python313Packages.types-aiobotocore-redshift-data
- python313Packages.types-aiobotocore-redshift-serverless
- python313Packages.types-aiobotocore-rekognition
- python313Packages.types-aiobotocore-resiliencehub
- python313Packages.types-aiobotocore-resource-explorer-2
- python313Packages.types-aiobotocore-resource-groups
- python313Packages.types-aiobotocore-resourcegroupstaggingapi
- python313Packages.types-aiobotocore-robomaker
- python313Packages.types-aiobotocore-rolesanywhere
- python313Packages.types-aiobotocore-route53
- python313Packages.types-aiobotocore-route53-recovery-cluster
- python313Packages.types-aiobotocore-route53-recovery-control-config
- python313Packages.types-aiobotocore-route53-recovery-readiness
- python313Packages.types-aiobotocore-route53domains
- python313Packages.types-aiobotocore-route53resolver
- python313Packages.types-aiobotocore-rum
- python313Packages.types-aiobotocore-s3
- python313Packages.types-aiobotocore-s3control
- python313Packages.types-aiobotocore-s3outposts
- python313Packages.types-aiobotocore-sagemaker
- python313Packages.types-aiobotocore-sagemaker-a2i-runtime
- python313Packages.types-aiobotocore-sagemaker-edge
- python313Packages.types-aiobotocore-sagemaker-featurestore-runtime
- python313Packages.types-aiobotocore-sagemaker-geospatial
- python313Packages.types-aiobotocore-sagemaker-metrics
- python313Packages.types-aiobotocore-sagemaker-runtime
- python313Packages.types-aiobotocore-savingsplans
- python313Packages.types-aiobotocore-scheduler
- python313Packages.types-aiobotocore-schemas
- python313Packages.types-aiobotocore-sdb
- python313Packages.types-aiobotocore-secretsmanager
- python313Packages.types-aiobotocore-securityhub
- python313Packages.types-aiobotocore-securitylake
- python313Packages.types-aiobotocore-serverlessrepo
- python313Packages.types-aiobotocore-service-quotas
- python313Packages.types-aiobotocore-servicecatalog
- python313Packages.types-aiobotocore-servicecatalog-appregistry
- python313Packages.types-aiobotocore-servicediscovery
- python313Packages.types-aiobotocore-ses
- python313Packages.types-aiobotocore-sesv2
- python313Packages.types-aiobotocore-shield
- python313Packages.types-aiobotocore-signer
- python313Packages.types-aiobotocore-simspaceweaver
- python313Packages.types-aiobotocore-sms
- python313Packages.types-aiobotocore-sms-voice
- python313Packages.types-aiobotocore-snow-device-management
- python313Packages.types-aiobotocore-snowball
- python313Packages.types-aiobotocore-sns
- python313Packages.types-aiobotocore-sqs
- python313Packages.types-aiobotocore-ssm
- python313Packages.types-aiobotocore-ssm-contacts
- python313Packages.types-aiobotocore-ssm-incidents
- python313Packages.types-aiobotocore-ssm-sap
- python313Packages.types-aiobotocore-sso
- python313Packages.types-aiobotocore-sso-admin
- python313Packages.types-aiobotocore-sso-oidc
- python313Packages.types-aiobotocore-stepfunctions
- python313Packages.types-aiobotocore-storagegateway
- python313Packages.types-aiobotocore-sts
- python313Packages.types-aiobotocore-support
- python313Packages.types-aiobotocore-support-app
- python313Packages.types-aiobotocore-swf
- python313Packages.types-aiobotocore-synthetics
- python313Packages.types-aiobotocore-textract
- python313Packages.types-aiobotocore-timestream-query
- python313Packages.types-aiobotocore-timestream-write
- python313Packages.types-aiobotocore-tnb
- python313Packages.types-aiobotocore-transcribe
- python313Packages.types-aiobotocore-transfer
- python313Packages.types-aiobotocore-translate
- python313Packages.types-aiobotocore-verifiedpermissions
- python313Packages.types-aiobotocore-voice-id
- python313Packages.types-aiobotocore-vpc-lattice
- python313Packages.types-aiobotocore-waf
- python313Packages.types-aiobotocore-waf-regional
- python313Packages.types-aiobotocore-wafv2
- python313Packages.types-aiobotocore-wellarchitected
- python313Packages.types-aiobotocore-wisdom
- python313Packages.types-aiobotocore-workdocs
- python313Packages.types-aiobotocore-worklink
- python313Packages.types-aiobotocore-workmail
- python313Packages.types-aiobotocore-workmailmessageflow
- python313Packages.types-aiobotocore-workspaces
- python313Packages.types-aiobotocore-workspaces-web
- python313Packages.types-aiobotocore-xray
- python313Packages.weasel
- snowflake-cli
- vscode-extensions.kddejong.vscode-cfn-lint

---

aws-sam-cli
<pre>[gw9] linux -- Python 3.13.13 /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13

self = &lt;tests.unit.lib.samconfig.test_samconfig.TestSamConfig testMethod=test_config_uses_default_if_none_provided&gt;

    def test_config_uses_default_if_none_provided(self):
        self.samconfig = SamConfig(self.config_dir)
        self.samconfig.put(  # put some config options so it creates the file
            cmd_names=[&quot;any&quot;, &quot;command&quot;], section=&quot;section&quot;, key=&quot;key&quot;, value=&quot;value&quot;
        )
        self.samconfig.flush()

&gt;       self.assertTrue(Path(self.config_dir, DEFAULT_CONFIG_FILE_NAME).exists())
E       AssertionError: False is not true

tests/unit/lib/samconfig/test_samconfig.py:257: AssertionError
=========================== short test summary info ============================
FAILED tests/unit/lib/samconfig/test_samconfig.py::TestSamConfig::test_config_priority - AssertionError: PosixPath(&#x27;/build/source/samconfig.toml&#x27;) != PosixPath(&#x27;/bu...
FAILED tests/unit/lib/samconfig/test_samconfig.py::TestSamConfig::test_add_params_from_different_cmd_names - AssertionError: False is not true
FAILED tests/unit/lib/samconfig/test_samconfig.py::TestSamConfig::test_config_uses_default_if_none_provided - AssertionError: False is not true
======= 3 failed, 7823 passed, 12 skipped, 28 subtests passed in 25.60s ========</pre>

mcp-nixos
<pre>        if text_file is None:
            pytest.skip(&quot;no small text file found in first store entry&quot;)

        result = await _store_read(text_file, 2000)
&gt;       assert &quot;Error&quot; not in result
E       AssertionError: assert &#x27;Error&#x27; not in &#x27;File: /nix/...):\n    pass&#x27;
E
E         &#x27;Error&#x27; is contained here:
E           File: /nix/store/qwvb2rw3fxcwdrz29j5yr8n4ch5wpp06-python3.13-mcp-1.26.0/lib/python3.13/site-packages/mcp/types.py
E           Size: 63.4 KB
E
E           from collections.abc import Callable
E           from datetime import datetime...
E
E         ...Full output truncated (1998 lines hidden), use &#x27;-vv&#x27; to show

tests/test_store.py:264: AssertionError
=========================== short test summary info ============================
FAILED tests/test_store.py::TestStoreReadTextFile::test_read_text_file - AssertionError: assert &#x27;Error&#x27; not in &#x27;File: /nix/...):\n    pass&#x27;
================= 1 failed, 282 passed, 1 deselected in 3.26s ==================</pre>

---

python313Packages.daft
<pre>  File &quot;/nix/store/h5rns30kb61i9qmh6fjirn5dn8zwzqv7-python3.13-pytest-xdist-3.8.0/lib/python3.13/site-packages/xdist/remote.py&quot;, line 427 in &lt;module&gt;
  File &quot;/nix/store/5nk3dbj3j4vas6vwxzyx5nk2avr8fszh-python3.13-execnet-2.1.2/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 1291 in executetask
  File &quot;/nix/store/5nk3dbj3j4vas6vwxzyx5nk2avr8fszh-python3.13-execnet-2.1.2/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 341 in run
  File &quot;/nix/store/5nk3dbj3j4vas6vwxzyx5nk2avr8fszh-python3.13-execnet-2.1.2/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 411 in _perform_spawn
  File &quot;/nix/store/5nk3dbj3j4vas6vwxzyx5nk2avr8fszh-python3.13-execnet-2.1.2/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 389 in integrate_as_primary_thread
  File &quot;/nix/store/5nk3dbj3j4vas6vwxzyx5nk2avr8fszh-python3.13-execnet-2.1.2/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 1273 in serve
  File &quot;/nix/store/5nk3dbj3j4vas6vwxzyx5nk2avr8fszh-python3.13-execnet-2.1.2/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 1806 in serve
  File &quot;&lt;string&gt;&quot;, line 8 in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1 in &lt;module&gt;

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, pyarrow.lib, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._generator, numpy.random._mt19937, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pyarrow._compute, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing, _brotli, backports.zstd._zstd, yaml._yaml, charset_normalizer.md, charset_normalizer.cd, requests.packages.charset_normalizer.md, requests.packages.chardet.md, requests.packages.charset_normalizer.cd, requests.packages.chardet.cd, markupsafe._speedups, PIL._imaging, pyarrow._acero, pyarrow._fs, pyarrow._csv, pyarrow._json, pyarrow._substrait, pyarrow._dataset, pyarrow._dataset_orc, pyarrow._parquet, pyarrow._azurefs, pyarrow._hdfs, pyarrow._gcsfs, pyarrow._s3fs, pyarrow._parquet_encryption, pyarrow._dataset_parquet_encryption, pyarrow._dataset_parquet, msgpack._cmsgpack, google._upb._message, psutil._psutil_linux, ray._raylet, zstandard.backend_c, multidict._multidict, yarl._quoting_c, propcache._helpers_c, aiohttp._http_writer, aiohttp._http_parser, aiohttp._websocket.mask, aiohttp._websocket.reader_c, _cffi_backend, frozenlist._frozenlist, av._core, av.logging, av.buffer, av.audio.format, av.error, av.dictionary, av.container.pyio, av.option, av.descriptor, av.format, av.index, av.utils, av.stream, av.container.streams, av.sidedata.encparams, av.sidedata.motionvectors, av.sidedata.sidedata, av.opaque, av.packet, av.container.input, av.container.output, av.container.core, av.codec.context, av.video.format, av.video.reformatter, av.plane, av.video.plane, av.video.frame, av.video.stream, av.codec.hwaccel, av.codec.codec, av.frame, av.audio.layout, av.audio.plane, av.audio.frame, av.audio.stream, av.filter.link, av.filter.context, av.filter.graph, av.filter.filter, av.filter.loudnorm, av.audio.resampler, av.audio.codeccontext, av.audio.fifo, av.bitstream, av.device, av.video.codeccontext, lz4._version, lz4.frame._frame (total: 142)
[gw8] node down: Not properly terminated

maximum crashed workers reached: 8
[gw9] node down: Not properly terminated

maximum crashed workers reached: 8

================== xdist: maximum crashed workers reached: 8 ===================
============================= 4 skipped in 48.63s ==============================</pre>
