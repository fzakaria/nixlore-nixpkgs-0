From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/eval/compare: ping maintainers of removed packages
Date: Sat, 30 Aug 2025 19:24:11 +0000
Message-ID: <438652.r3171193178@nixpkgs.nixlore.dev>
In-Reply-To: <438652@nixpkgs.nixlore.dev>
References: <438652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438652#pullrequestreview-3171193178
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

SGTM. Is it expected that we only [tested](https://github.com/NixOS/nixpkgs/actions/runs/17345759082/job/49245500546?pr=438652) `prepare` and not any of the `pr.yml`, `push.yml`, or `merge-group.yml` workflows?

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
