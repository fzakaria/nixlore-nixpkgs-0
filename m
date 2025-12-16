From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers: drop inactive committers
Date: Tue, 16 Dec 2025 00:25:35 +0000
Message-ID: <467259.rc2621271056@nixpkgs.nixlore.dev>
In-Reply-To: <467259.rc2604191680@nixpkgs.nixlore.dev>
References: <467259@nixpkgs.nixlore.dev> <467259.rc2604191680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467259#discussion_r2621271056
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
> @@ -501,7 +497,6 @@
>      },
>      "members": {
>        "cpages": 411324,
> -      "edwtjo": 54799,

Now done myself in https://github.com/NixOS/nixpkgs/pull/471116 (though CI doesn't actually error because kodi does not have a `lib.teams` entry)
