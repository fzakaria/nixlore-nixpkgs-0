From: "Ghastrum" <Ghastrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torlink: init at 1.4.1
Date: Tue, 14 Jul 2026 13:53:38 +0000
Message-ID: <537974.c4969950060@nixpkgs.nixlore.dev>
In-Reply-To: <537974@nixpkgs.nixlore.dev>
References: <537974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537974#issuecomment-4969950060
X-GitHub-Login: Ghastrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > [Nodedatachannel](https://github.com/murat-dogan/node-datachannel/tree/master) requires 0.24.2, it's in the CMakeLists.txt
> > > > 
> > > > I never tried to build it with 0.24.1, I picked the most up-to-date and seemingly stable version.
> > > > 
> > > > As for the commit, yeah I was really tired yesterday and messed up. I'll revert back and squash when I am back from work.
> > > 
> > > Still very much recommend to start with an update request for the nixpkgs derivation of libdatachannel and building with that rather than maintaining a local derivation
> > 
> > What's the etiquette for an update request, shooting them a mail, or just tagging here so they see our convo?
> 
> nixpkgs > open issue > update request
> fill it out,  @ the maintainer, mention this PR and probably convert this PR to draft for now. You can submit your own PR updating it and just @ the maintainer in it to speed it up (if this is just a hash update)

Gotcha! I'll get to it when I am off work. Appreciate your help, and thanks for being very informative 😁
