From: "hukaidong" <hukaidong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.5.11 -> 1.6.42
Date: Tue, 23 Sep 2025 17:48:45 +0000
Message-ID: <445315.c3324989153@nixpkgs.nixlore.dev>
In-Reply-To: <445315@nixpkgs.nixlore.dev>
References: <445315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445315#issuecomment-3324989153
X-GitHub-Login: hukaidong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Change commit message to `code-cursor: 1.5.11 -> 1.6.42`.

Commit message overwrote.

> > I'm not quite familiar with things needs to be done here. Is there any extra effort I need to check before submit this pull request?
> 
> It is generally recommended to check by building it after an update. I believe it is also buildable by a gh bot command but I'm not sure how.
> 
> For now, I'll check if this runs on aarch64-darwin. This commit seems good to me.

I've used 1.6.42 in my local machine through `nix profile install .#code-cursor-fhs`. And it works for me at least in last few days.
