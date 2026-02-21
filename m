From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] python3Packages.cmd2: 3.1.0 -> 3.2.1; python3Packages.rich: 14.2.0 -> 14.3.3
Date: Sat, 21 Feb 2026 20:29:40 +0000
Message-ID: <492830.c3939392305@nixpkgs.nixlore.dev>
In-Reply-To: <492830@nixpkgs.nixlore.dev>
References: <492830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492830#issuecomment-3939392305
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492830`
Commit: `72091d60377f7bf1bcfcb81de229cd1ac32d64b1`

---
### `x86_64-linux`

  :x: 93 packages failed to build:

- expliot
- expliot.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.cliff
- python314Packages.cliff.dist
- python314Packages.hacking
- python314Packages.hacking.dist
- python314Packages.jenkins-job-builder
- python314Packages.jenkins-job-builder.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.openstacksdk
- python314Packages.openstacksdk.dist
- python314Packages.openstacksdk.man
- python314Packages.os-client-config
- python314Packages.os-client-config.dist
- python314Packages.osc-lib
- python314Packages.osc-lib.dist
- python314Packages.osc-placement
- python314Packages.osc-placement.dist
- python314Packages.oslo-concurrency
- python314Packages.oslo-concurrency.dist
- python314Packages.oslo-config
- python314Packages.oslo-config.dist
- python314Packages.oslo-context
- python314Packages.oslo-context.dist
- python314Packages.oslo-db
- python314Packages.oslo-db.dist
- python314Packages.oslo-i18n
- python314Packages.oslo-i18n.dist
- python314Packages.oslo-log
- python314Packages.oslo-log.dist
- python314Packages.oslo-metrics
- python314Packages.oslo-metrics.dist
- python314Packages.oslo-serialization
- python314Packages.oslo-serialization.dist
- python314Packages.oslo-utils
- python314Packages.oslo-utils.dist
- python314Packages.osprofiler
- python314Packages.osprofiler.dist
- python314Packages.pyghmi
- python314Packages.pyghmi.dist
- python314Packages.python-aodhclient
- python314Packages.python-aodhclient.dist
- python314Packages.python-barbicanclient
- python314Packages.python-barbicanclient.dist
- python314Packages.python-cinderclient
- python314Packages.python-cinderclient.dist
- python314Packages.python-designateclient
- python314Packages.python-designateclient.dist
- python314Packages.python-glanceclient
- python314Packages.python-glanceclient.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
- python314Packages.python-jenkins
- python314Packages.python-jenkins.dist
- python314Packages.python-keystoneclient
- python314Packages.python-keystoneclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-novaclient
- python314Packages.python-novaclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.stestr
- python314Packages.stestr.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- sccmhunter
- sccmhunter.dist

  :white_check_mark: 112 packages built:

- baboossh
- baboossh.dist
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- faraday-cli
- faraday-cli.dist
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- html5validator
- html5validator.dist
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- jenkins-job-builder (python313Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python313Packages.jenkins-job-builder.dist)
- kolla
- kolla.dist
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nmap-parse
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.cliff
- python313Packages.cliff.dist
- python313Packages.cmd2
- python313Packages.cmd2-ext-test
- python313Packages.cmd2-ext-test.dist
- python313Packages.cmd2.dist
- python313Packages.hacking
- python313Packages.hacking.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.oslo-config
- python313Packages.oslo-config.dist
- python313Packages.oslo-context
- python313Packages.oslo-context.dist
- python313Packages.oslo-db
- python313Packages.oslo-db.dist
- python313Packages.oslo-i18n
- python313Packages.oslo-i18n.dist
- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.oslo-serialization
- python313Packages.oslo-serialization.dist
- python313Packages.oslo-utils
- python313Packages.oslo-utils.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
- python313Packages.pysim
- python313Packages.pysim.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-cinderclient
- python313Packages.python-cinderclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-jenkins
- python313Packages.python-jenkins.dist
- python313Packages.python-keystoneclient
- python313Packages.python-keystoneclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python313Packages.stestr
- python313Packages.stestr.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.cmd2
- python314Packages.cmd2-ext-test
- python314Packages.cmd2-ext-test.dist
- python314Packages.cmd2.dist
- python314Packages.pysim
- python314Packages.pysim.dist
- reno
- reno.dist

---
### `aarch64-linux`

  :x: 93 packages failed to build:

- expliot
- expliot.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.cliff
- python314Packages.cliff.dist
- python314Packages.hacking
- python314Packages.hacking.dist
- python314Packages.jenkins-job-builder
- python314Packages.jenkins-job-builder.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.openstacksdk
- python314Packages.openstacksdk.dist
- python314Packages.openstacksdk.man
- python314Packages.os-client-config
- python314Packages.os-client-config.dist
- python314Packages.osc-lib
- python314Packages.osc-lib.dist
- python314Packages.osc-placement
- python314Packages.osc-placement.dist
- python314Packages.oslo-concurrency
- python314Packages.oslo-concurrency.dist
- python314Packages.oslo-config
- python314Packages.oslo-config.dist
- python314Packages.oslo-context
- python314Packages.oslo-context.dist
- python314Packages.oslo-db
- python314Packages.oslo-db.dist
- python314Packages.oslo-i18n
- python314Packages.oslo-i18n.dist
- python314Packages.oslo-log
- python314Packages.oslo-log.dist
- python314Packages.oslo-metrics
- python314Packages.oslo-metrics.dist
- python314Packages.oslo-serialization
- python314Packages.oslo-serialization.dist
- python314Packages.oslo-utils
- python314Packages.oslo-utils.dist
- python314Packages.osprofiler
- python314Packages.osprofiler.dist
- python314Packages.pyghmi
- python314Packages.pyghmi.dist
- python314Packages.python-aodhclient
- python314Packages.python-aodhclient.dist
- python314Packages.python-barbicanclient
- python314Packages.python-barbicanclient.dist
- python314Packages.python-cinderclient
- python314Packages.python-cinderclient.dist
- python314Packages.python-designateclient
- python314Packages.python-designateclient.dist
- python314Packages.python-glanceclient
- python314Packages.python-glanceclient.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
- python314Packages.python-jenkins
- python314Packages.python-jenkins.dist
- python314Packages.python-keystoneclient
- python314Packages.python-keystoneclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-novaclient
- python314Packages.python-novaclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.stestr
- python314Packages.stestr.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- sccmhunter
- sccmhunter.dist

  :white_check_mark: 112 packages built:

- baboossh
- baboossh.dist
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- faraday-cli
- faraday-cli.dist
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- html5validator
- html5validator.dist
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- jenkins-job-builder (python313Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python313Packages.jenkins-job-builder.dist)
- kolla
- kolla.dist
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nmap-parse
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.cliff
- python313Packages.cliff.dist
- python313Packages.cmd2
- python313Packages.cmd2-ext-test
- python313Packages.cmd2-ext-test.dist
- python313Packages.cmd2.dist
- python313Packages.hacking
- python313Packages.hacking.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.oslo-config
- python313Packages.oslo-config.dist
- python313Packages.oslo-context
- python313Packages.oslo-context.dist
- python313Packages.oslo-db
- python313Packages.oslo-db.dist
- python313Packages.oslo-i18n
- python313Packages.oslo-i18n.dist
- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.oslo-serialization
- python313Packages.oslo-serialization.dist
- python313Packages.oslo-utils
- python313Packages.oslo-utils.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
- python313Packages.pysim
- python313Packages.pysim.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-cinderclient
- python313Packages.python-cinderclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-jenkins
- python313Packages.python-jenkins.dist
- python313Packages.python-keystoneclient
- python313Packages.python-keystoneclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python313Packages.stestr
- python313Packages.stestr.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.cmd2
- python314Packages.cmd2-ext-test
- python314Packages.cmd2-ext-test.dist
- python314Packages.cmd2.dist
- python314Packages.pysim
- python314Packages.pysim.dist
- reno
- reno.dist

---
### `aarch64-darwin`

  :x: 132 packages failed to build:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.cliff
- python314Packages.cliff.dist
- python314Packages.hacking
- python314Packages.hacking.dist
- python314Packages.jenkins-job-builder
- python314Packages.jenkins-job-builder.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.openstacksdk
- python314Packages.openstacksdk.dist
- python314Packages.openstacksdk.man
- python314Packages.os-client-config
- python314Packages.os-client-config.dist
- python314Packages.osc-lib
- python314Packages.osc-lib.dist
- python314Packages.osc-placement
- python314Packages.osc-placement.dist
- python314Packages.oslo-concurrency
- python314Packages.oslo-concurrency.dist
- python314Packages.oslo-config
- python314Packages.oslo-config.dist
- python314Packages.oslo-context
- python314Packages.oslo-context.dist
- python314Packages.oslo-db
- python314Packages.oslo-db.dist
- python314Packages.oslo-i18n
- python314Packages.oslo-i18n.dist
- python314Packages.oslo-log
- python314Packages.oslo-log.dist
- python314Packages.oslo-metrics
- python314Packages.oslo-metrics.dist
- python314Packages.oslo-serialization
- python314Packages.oslo-serialization.dist
- python314Packages.oslo-utils
- python314Packages.oslo-utils.dist
- python314Packages.osprofiler
- python314Packages.osprofiler.dist
- python314Packages.pyghmi
- python314Packages.pyghmi.dist
- python314Packages.python-aodhclient
- python314Packages.python-aodhclient.dist
- python314Packages.python-barbicanclient
- python314Packages.python-barbicanclient.dist
- python314Packages.python-cinderclient
- python314Packages.python-cinderclient.dist
- python314Packages.python-designateclient
- python314Packages.python-designateclient.dist
- python314Packages.python-glanceclient
- python314Packages.python-glanceclient.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
- python314Packages.python-jenkins
- python314Packages.python-jenkins.dist
- python314Packages.python-keystoneclient
- python314Packages.python-keystoneclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-novaclient
- python314Packages.python-novaclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.stestr
- python314Packages.stestr.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- sccmhunter
- sccmhunter.dist

  :white_check_mark: 71 packages built:

- baboossh
- baboossh.dist
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- faraday-cli
- faraday-cli.dist
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- html5validator
- html5validator.dist
- jenkins-job-builder (python313Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python313Packages.jenkins-job-builder.dist)
- kolla
- kolla.dist
- nmap-parse
- python313Packages.cliff
- python313Packages.cliff.dist
- python313Packages.cmd2
- python313Packages.cmd2-ext-test
- python313Packages.cmd2-ext-test.dist
- python313Packages.cmd2.dist
- python313Packages.hacking
- python313Packages.hacking.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.oslo-config
- python313Packages.oslo-config.dist
- python313Packages.oslo-context
- python313Packages.oslo-context.dist
- python313Packages.oslo-db
- python313Packages.oslo-db.dist
- python313Packages.oslo-i18n
- python313Packages.oslo-i18n.dist
- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.oslo-serialization
- python313Packages.oslo-serialization.dist
- python313Packages.oslo-utils
- python313Packages.oslo-utils.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
- python313Packages.pysim
- python313Packages.pysim.dist
- python313Packages.python-cinderclient
- python313Packages.python-cinderclient.dist
- python313Packages.python-jenkins
- python313Packages.python-jenkins.dist
- python313Packages.python-keystoneclient
- python313Packages.python-keystoneclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.stestr
- python313Packages.stestr.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.cmd2
- python314Packages.cmd2-ext-test
- python314Packages.cmd2-ext-test.dist
- python314Packages.cmd2.dist
- python314Packages.pysim
- python314Packages.pysim.dist
- reno
- reno.dist

---

Error logs: `x86_64-linux`

expliot
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built expliot-0.11.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/expliot-0.11.1...OK
Repacking wheel as ./expliot-0.11.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for expliot-0.11.1-py3-none-any.whl
  - cmd2&lt;3.0.0,&gt;=2.4.3 not satisfied by version 3.2.1</pre>

python314Packages.cliff
<pre>      File &quot;/nix/store/a43z433p9h0dywi2jp7pvhsmjxysqas4-python3.14-cliff-4.13.1/lib/python3.14/site-packages/cliff/sphinxext.py&quot;, line 451, in run
        return self._generate_app_node(app, application_name)
               ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
      File &quot;/nix/store/a43z433p9h0dywi2jp7pvhsmjxysqas4-python3.14-cliff-4.13.1/lib/python3.14/site-packages/cliff/sphinxext.py&quot;, line 363, in _generate_app_node
        for line in _format_parser(parser):
                    ~~~~~~~~~~~~~~^^^^^^^^
      File &quot;/nix/store/a43z433p9h0dywi2jp7pvhsmjxysqas4-python3.14-cliff-4.13.1/lib/python3.14/site-packages/cliff/sphinxext.py&quot;, line 228, in _format_parser
        for line in _format_usage(parser):
                    ~~~~~~~~~~~~~^^^^^^^^
      File &quot;/nix/store/a43z433p9h0dywi2jp7pvhsmjxysqas4-python3.14-cliff-4.13.1/lib/python3.14/site-packages/cliff/sphinxext.py&quot;, line 87, in _format_usage
        opt_usage = fmt._format_actions_usage(optionals, groups)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^
    AttributeError: &#x27;HelpFormatter&#x27; object has no attribute &#x27;_format_actions_usage&#x27;

The full traceback has been saved in:
/build/sphinx-err-qs9ulk4v.log

To report this error to the developers, please open an issue at &lt;https://github.com/sphinx-doc/sphinx/issues/&gt;. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>

sccmhunter
<pre>wrapping `/nix/store/6qb9a2q1s5piy4zaxjid2dan1fgnink1-sccmhunter-1.1.10/bin/sccmhunter.py&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Found duplicated packages in closure for dependency &#x27;rich&#x27;:
  rich 14.3.3 (/nix/store/6n7vn5y82dgjvk8180xbjh261hdxc6ql-python3.12-rich-14.3.3)
    dependency chain:
      this derivation: /nix/store/6qb9a2q1s5piy4zaxjid2dan1fgnink1-sccmhunter-1.1.10
      ...depending on: /nix/store/7gkfrvpnyy62sa0cym6zddmddkszxfjr-python3.12-cmd2-3.2.1
      ...depending on: /nix/store/6n7vn5y82dgjvk8180xbjh261hdxc6ql-python3.12-rich-14.3.3
  rich 14.2.0 (/nix/store/7y4spvka0d6zlj6labyx9w791rjgihkj-python3.12-rich-14.2.0)
    dependency chain:
      this derivation: /nix/store/6qb9a2q1s5piy4zaxjid2dan1fgnink1-sccmhunter-1.1.10
      ...depending on: /nix/store/7y4spvka0d6zlj6labyx9w791rjgihkj-python3.12-rich-14.2.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

---

Error logs: `aarch64-linux`

expliot
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built expliot-0.11.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/expliot-0.11.1...OK
Repacking wheel as ./expliot-0.11.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for expliot-0.11.1-py3-none-any.whl
  - cmd2&lt;3.0.0,&gt;=2.4.3 not satisfied by version 3.2.1</pre>

python314Packages.cliff
<pre>      File &quot;/nix/store/f08bzv6q2hjqbyymaikr3h6fiaam2rzf-python3.14-cliff-4.13.1/lib/python3.14/site-packages/cliff/sphinxext.py&quot;, line 451, in run
        return self._generate_app_node(app, application_name)
               ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
      File &quot;/nix/store/f08bzv6q2hjqbyymaikr3h6fiaam2rzf-python3.14-cliff-4.13.1/lib/python3.14/site-packages/cliff/sphinxext.py&quot;, line 363, in _generate_app_node
        for line in _format_parser(parser):
                    ~~~~~~~~~~~~~~^^^^^^^^
      File &quot;/nix/store/f08bzv6q2hjqbyymaikr3h6fiaam2rzf-python3.14-cliff-4.13.1/lib/python3.14/site-packages/cliff/sphinxext.py&quot;, line 228, in _format_parser
        for line in _format_usage(parser):
                    ~~~~~~~~~~~~~^^^^^^^^
      File &quot;/nix/store/f08bzv6q2hjqbyymaikr3h6fiaam2rzf-python3.14-cliff-4.13.1/lib/python3.14/site-packages/cliff/sphinxext.py&quot;, line 87, in _format_usage
        opt_usage = fmt._format_actions_usage(optionals, groups)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^
    AttributeError: &#x27;HelpFormatter&#x27; object has no attribute &#x27;_format_actions_usage&#x27;

The full traceback has been saved in:
/build/sphinx-err-qo2z4jtq.log

To report this error to the developers, please open an issue at &lt;https://github.com/sphinx-doc/sphinx/issues/&gt;. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>

sccmhunter
<pre>patching script interpreter paths in /nix/store/zm2sdlpngzaldy4928gdq8fqjfs6jghb-sccmhunter-1.1.10-dist
Rewriting #!/nix/store/p3dgpm3z2s0k2sf6838ybrqvz6r89ry2-python3-3.12.12/bin/python3.12 to #!/nix/store/p3dgpm3z2s0k2sf6838ybrqvz6r89ry2-python3-3.12.12
wrapping `/nix/store/y0bhps2d5cnxwpahi5s9bil37zs66s7c-sccmhunter-1.1.10/bin/sccmhunter.py&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Found duplicated packages in closure for dependency &#x27;rich&#x27;:
  rich 14.3.3 (/nix/store/h4nqwybdlhqnc98k6zvh8aba4a573p6s-python3.12-rich-14.3.3)
    dependency chain:
      this derivation: /nix/store/y0bhps2d5cnxwpahi5s9bil37zs66s7c-sccmhunter-1.1.10
      ...depending on: /nix/store/qf5yvg3j49b07d68433lz25hysq629gc-python3.12-cmd2-3.2.1
      ...depending on: /nix/store/h4nqwybdlhqnc98k6zvh8aba4a573p6s-python3.12-rich-14.3.3
  rich 14.2.0 (/nix/store/78nzl62mm0fhb9aiyz19zpsh8mq5wgp7-python3.12-rich-14.2.0)
    dependency chain:
      this derivation: /nix/store/y0bhps2d5cnxwpahi5s9bil37zs66s7c-sccmhunter-1.1.10
      ...depending on: /nix/store/78nzl62mm0fhb9aiyz19zpsh8mq5wgp7-python3.12-rich-14.2.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

---

Error logs: `aarch64-darwin`

python314Packages.cliff
<pre>      File &quot;/nix/store/6ij6d1d5r0a11wiwv7d15sq537p3na37-python3.14-cliff-4.13.1/lib/python3.14/site-packages/cliff/sphinxext.py&quot;, line 451, in run
        return self._generate_app_node(app, application_name)
               ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
      File &quot;/nix/store/6ij6d1d5r0a11wiwv7d15sq537p3na37-python3.14-cliff-4.13.1/lib/python3.14/site-packages/cliff/sphinxext.py&quot;, line 363, in _generate_app_node
        for line in _format_parser(parser):
                    ~~~~~~~~~~~~~~^^^^^^^^
      File &quot;/nix/store/6ij6d1d5r0a11wiwv7d15sq537p3na37-python3.14-cliff-4.13.1/lib/python3.14/site-packages/cliff/sphinxext.py&quot;, line 228, in _format_parser
        for line in _format_usage(parser):
                    ~~~~~~~~~~~~~^^^^^^^^
      File &quot;/nix/store/6ij6d1d5r0a11wiwv7d15sq537p3na37-python3.14-cliff-4.13.1/lib/python3.14/site-packages/cliff/sphinxext.py&quot;, line 87, in _format_usage
        opt_usage = fmt._format_actions_usage(optionals, groups)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^
    AttributeError: &#x27;HelpFormatter&#x27; object has no attribute &#x27;_format_actions_usage&#x27;

The full traceback has been saved in:
/nix/var/nix/builds/nix-91761-4154471042/sphinx-err-a8v5jr04.log

To report this error to the developers, please open an issue at &lt;https://github.com/sphinx-doc/sphinx/issues/&gt;. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>

sccmhunter
<pre>patching script interpreter paths in /nix/store/1r68fvj9flp6nydxsrlmh7g7qjrcd322-sccmhunter-1.1.10-dist
Rewriting #!/nix/store/6m0sga6inpabxm4nh7ab8zvychy66d48-python3-3.12.12/bin/python3.12 to #!/nix/store/6m0sga6inpabxm4nh7ab8zvychy66d48-python3-3.12.12
wrapping `/nix/store/bzjmbwr6f6ay5ma39gb5wlf9dply09v0-sccmhunter-1.1.10/bin/sccmhunter.py&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Found duplicated packages in closure for dependency &#x27;rich&#x27;:
  rich 14.3.3 (/nix/store/ykvbacznmbnn0q1m59nnrr65pk1abwm8-python3.12-rich-14.3.3)
    dependency chain:
      this derivation: /nix/store/bzjmbwr6f6ay5ma39gb5wlf9dply09v0-sccmhunter-1.1.10
      ...depending on: /nix/store/dnxw851p199jdrcdh6zbmcq2zwp9fkvz-python3.12-cmd2-3.2.1
      ...depending on: /nix/store/ykvbacznmbnn0q1m59nnrr65pk1abwm8-python3.12-rich-14.3.3
  rich 14.2.0 (/nix/store/wjxrwh8pn21y7z70x34krmdaxr69vhgh-python3.12-rich-14.2.0)
    dependency chain:
      this derivation: /nix/store/bzjmbwr6f6ay5ma39gb5wlf9dply09v0-sccmhunter-1.1.10
      ...depending on: /nix/store/wjxrwh8pn21y7z70x34krmdaxr69vhgh-python3.12-rich-14.2.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>
