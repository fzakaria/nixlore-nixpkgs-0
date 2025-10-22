From: "lunaticabs" <lunaticabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mat4py: init at 0.6.0
Date: Wed, 22 Oct 2025 07:22:05 +0000
Message-ID: <454464.c3430810120@nixpkgs.nixlore.dev>
In-Reply-To: <454464@nixpkgs.nixlore.dev>
References: <454464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454464#issuecomment-3430810120
X-GitHub-Login: lunaticabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am against adding inactive python project to nixpkgs.
> 
> This packages is purely python script, you can pip install it.

I don't like use pip. And i said, this is necessary for me to add [mmpretrain](https://github.com/open-mmlab/mmpretrain) into nixpkgs.

Yes, I need mmpretrain, and I have built it on my PC. And I also would like to commit my config to nix community (If someone also want to use nix to build mmpretrain, instead of conda like stuff) . If community don't need things like this, I will close this PR.
