From: "ItsAzM8" <ItsAzM8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.dc_580: fix fabricmanager hash
Date: Fri, 04 Dec 2026 02:37:04 +0000
Message-ID: <596941.c7399149370@nixpkgs.nixlore.dev>
In-Reply-To: <596941@nixpkgs.nixlore.dev>
References: <596941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596941#issuecomment-7399149370
X-GitHub-Login: ItsAzM8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> +1 on this. Has occured for me.
> 
> This also happened during the 26.05 release. I would imagine that because fabricmanager isn't being built in hydra, that's why this isn't getting caught in the release cycles.
> 
> Can we get this to at least get evaluated in hydra so it gets caught?

@edwtjo any ideas?
