From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] zabbix70: 7.0.16 -> 7.0.19
Date: Sun, 05 Oct 2025 01:20:29 +0000
Message-ID: <448691.c3368654180@nixpkgs.nixlore.dev>
In-Reply-To: <448691@nixpkgs.nixlore.dev>
References: <448691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448691#issuecomment-3368654180
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin agent2 support breaking seems to be a regression, and [seems to not be](https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18251654633/job/51966973513#step:7:1640) a sandboxing issue...
