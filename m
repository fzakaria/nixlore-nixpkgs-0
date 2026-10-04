From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for logging and monitoring agents
Date: Sun, 04 Oct 2026 19:58:35 +0000
Message-ID: <569813.c5983826651@nixpkgs.nixlore.dev>
In-Reply-To: <569813@nixpkgs.nixlore.dev>
References: <569813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569813#issuecomment-5983826651
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 569813`
Commit: [`4af7897531cda42c4609f54be8bbbc948dc43ca6`](https://github.com/NixOS/nixpkgs/commit/4af7897531cda42c4609f54be8bbbc948dc43ca6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4af7897531cda42c4609f54be8bbbc948dc43ca6..pull/569813/head))
Merge: [`fe283e87e82b5f92a35bb29bc050103a214d9c56`](https://github.com/NixOS/nixpkgs/commit/fe283e87e82b5f92a35bb29bc050103a214d9c56)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/37222086147/attempts/1

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- icinga2
- datadog-process-agent
- datadog-agent

  :white_check_mark: 11 packages built:

- filebeat (filebeat7)
- fluent-bit
- grafana-alloy
- graylog-6_0
- graylog-6_1
- icinga2-agent
- netdata
- netdataCloud
- node-problem-detector
- syslogng
- rsyslog

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- icinga2
- datadog-agent
- datadog-process-agent

  :white_check_mark: 11 packages built:

- filebeat (filebeat7)
- fluent-bit
- grafana-alloy
- graylog-6_0
- graylog-6_1
- icinga2-agent
- netdata
- netdataCloud
- node-problem-detector
- syslogng
- rsyslog
