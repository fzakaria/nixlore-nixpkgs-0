From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/github-teams.json: Automated sync
Date: Tue, 28 Oct 2025 20:56:03 +0000
Message-ID: <456477.rc2471014366@nixpkgs.nixlore.dev>
In-Reply-To: <456477.rc2470081842@nixpkgs.nixlore.dev>
References: <456477@nixpkgs.nixlore.dev> <456477.rc2470081842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456477#discussion_r2471014366
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
> @@ -912,17 +911,6 @@
>      },
>      "name": "SDL"
>    },
> -  "security": {

It's likely because we have the [Security manager role across the whole org](https://docs.github.com/en/organizations/managing-peoples-access-to-your-organization-with-roles/managing-security-managers-in-your-organization). We have the role since April or something like that.
