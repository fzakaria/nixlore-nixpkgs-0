From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use mkEnableOption for nixos options that manually do basically the same
Date: Thu, 03 Dec 2026 13:17:13 +0000
Message-ID: <587816.c7379588136@nixpkgs.nixlore.dev>
In-Reply-To: <587816@nixpkgs.nixlore.dev>
References: <587816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587816#issuecomment-7379588136
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is the treewide commit convention written down somewhere, i couldn't find it :see_no_evil: 
> 
> I basically just took the `nixos/README.md` commit conventions a bit liberally for my commit messages:
> > - Format the commit messages in the following way:
> > 
> >   ```
> >   nixos/(module): (init module | add setting | refactor | etc)
> > 
> >   (Motivation for change. Link to release notes. Additional information.)
> >   ```



Just replace the nixos/* with tree wide and make the message slightly more descriptive that it's about options
