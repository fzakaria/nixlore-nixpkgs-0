From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Refactor/readme and stylesheet
Date: Fri, 09 Oct 2026 16:36:08 +0000
Message-ID: <572065.rc4232365347@nixpkgs.nixlore.dev>
In-Reply-To: <572065.patch.09051cb6900f@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev> <572065.patch.09051cb6900f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065#discussion_r4232365347
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/styleguide.md b/doc/styleguide.md
> @@ -316,6 +316,16 @@ Delete on sight:
>  
>  Every word must earn its place.
>  
> +### One sentence per line
> +
> +Put each sentence in its own line.

Could also mention that you need to use two line breaks in markdown for it to render one linebreak.
single linebreaks in the markdown source are good, but i have to confirm, if we actually render them. 
I think we dont  :/
