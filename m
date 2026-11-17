From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-static-sites-client: 694f9b1be52be00b1b4cde5deb5bb4994154f9b6 -> a58ffd5ddfced557500b295844f2490acc313951
Date: Tue, 17 Nov 2026 13:43:08 +0000
Message-ID: <485949.r5939546263@nixpkgs.nixlore.dev>
In-Reply-To: <485949@nixpkgs.nixlore.dev>
References: <485949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485949#pullrequestreview-5939546263
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

versions.json matches the upstream manifest (https://swalocaldeploy.azureedge.net/downloads/versions.json) exactly. Built with nixpkgs-review on x86_64-linux; `StaticSitesClient --version` reports 1.0.0+a58ffd5d and `--help` works.

Reviewed-by: ZeikoFr <ZeikoFr@users.noreply.github.com>
