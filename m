From: "alden" <alden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fooyin: 0.13.1 -> 0.14.0
Date: Thu, 22 Oct 2026 01:53:14 +0000
Message-ID: <577141.c6330776885@nixpkgs.nixlore.dev>
In-Reply-To: <577141@nixpkgs.nixlore.dev>
References: <577141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577141#issuecomment-6330776885
X-GitHub-Login: alden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for opening this so quickly. I was also working on an update with a bunch of modernization changes.
> 
> If you want to include the changes, here's a patch:
> ...
>
> We'll probably want to look into getting Darwin support added as well, and a longer-term thing I want to figure out is a `mkFooyinPlugin` builder, similar to Yazi or Deadbeef. Luke recently added per my request an env. var we can use to allow plugins to exist in the nix store.

Thanks! That all sounds great. I'll apply your patch, and depending on how long you think the modernization changes will take, I'm also happy to close this PR or have you take it over.
