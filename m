From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: disable yet another flaky test
Date: Mon, 20 Jul 2026 14:41:46 +0000
Message-ID: <542558.c5023516209@nixpkgs.nixlore.dev>
In-Reply-To: <542558@nixpkgs.nixlore.dev>
References: <542558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542558#issuecomment-5023516209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this failing on Hydra or somewhere else?

Somewhere else with ZFS and layering of cgroups on top. I cannot dig you up more debugging infos without investing way to much time into that.
