From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ctrl-os: handle team with external membership
Date: Sun, 11 Jan 2026 15:49:17 +0000
Message-ID: <478793.rc2679769812@nixpkgs.nixlore.dev>
In-Reply-To: <478793.r3647944264@nixpkgs.nixlore.dev>
References: <478793@nixpkgs.nixlore.dev> <478793.r3647944264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478793#discussion_r2679769812
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
> @@ -641,7 +641,6 @@
>        "djacu": 7043297
>      },
>      "members": {
> -      "flyfloh": 74379,

This change drops me from the marketing team, which I believe is independent of what you are trying to achieve with external membership teams. It's also incorrect.
