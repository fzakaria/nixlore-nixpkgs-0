From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 14:58:27 +0000
Message-ID: <450864.rc2452406418@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2452406418
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -1153,13 +1146,6 @@ with lib.maintainers;
>      shortName = "ROCm";
>    };
>  
> -  ruby = {
> -    members = [ ];

67d3432a25d5f1dc8e2b4a9538923fd8629037d8 from https://github.com/NixOS/nixpkgs/pull/443679 was the last big update I see. Maybe @kirillrdy or @l0b0 want to resuscitate this team?
