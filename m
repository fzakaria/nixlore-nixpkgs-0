From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fetchFromGitea -> fetchFromCodeberg
Date: Sat, 03 Oct 2026 17:19:52 +0000
Message-ID: <569892.c5971586507@nixpkgs.nixlore.dev>
In-Reply-To: <569892@nixpkgs.nixlore.dev>
References: <569892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569892#issuecomment-5971586507
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use `treewide: fetchFromGitea -> fetchFromCodeberg` commit message.
> 
> ```shell
> git log --all --grep='^various:' --format='%H' | wc -l
>      394
> git log --all --grep='^treewide:' --format='%H' | wc -l
>     2988
> ```

Done, thank you!
