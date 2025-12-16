From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers: drop inactive committers
Date: Tue, 16 Dec 2025 00:24:21 +0000
Message-ID: <467259.rc2621269266@nixpkgs.nixlore.dev>
In-Reply-To: <467259.rc2604190367@nixpkgs.nixlore.dev>
References: <467259@nixpkgs.nixlore.dev> <467259.rc2604190367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467259#discussion_r2621269266
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
> @@ -261,7 +258,6 @@
>        "thefloweringash": 42933,
>        "tricktron": 16036882,
>        "uncenter": 47499684,
> -      "uri-canva": 33242106,

Now done myself in https://github.com/NixOS/nixpkgs/pull/471116 (though CI doesn't actually error because darwin-maintainers does not have a `lib.teams` entry)
