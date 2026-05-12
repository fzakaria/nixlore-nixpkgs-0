From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elk: 7.x -> 9.4.0 (elasticsearch, logstash, beats); drop journalbeat
Date: Tue, 12 May 2026 22:30:11 +0000
Message-ID: <518825.c4435349000@nixpkgs.nixlore.dev>
In-Reply-To: <518825@nixpkgs.nixlore.dev>
References: <518825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518825#issuecomment-4435349000
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518825`
Commit: `d33d3f6d42b8eecfddc874cd226220b013516474`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 12 packages built:

- auditbeat (auditbeat9)
- elasticsearch (elasticsearch9)
- elasticsearchPlugins.analysis-icu
- elasticsearchPlugins.analysis-kuromoji
- elasticsearchPlugins.analysis-phonetic
- elasticsearchPlugins.analysis-smartcn
- elasticsearchPlugins.discovery-ec2
- filebeat (filebeat9)
- heartbeat (heartbeat9)
- logstash (logstash9)
- metricbeat (metricbeat9)
- packetbeat (packetbeat9)
