From: "BadMomber" <BadMomber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventsourcingdb: init at 1.2.0
Date: Mon, 22 Dec 2025 13:28:45 +0000
Message-ID: <473262.c3682101162@nixpkgs.nixlore.dev>
In-Reply-To: <473262@nixpkgs.nixlore.dev>
References: <473262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473262#issuecomment-3682101162
X-GitHub-Login: BadMomber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > nixpkgs have a lot of unfree software, only provide nix files, so there shouldn't be any legal issues.
> > > 
> > > 
> > > Yes that is the case, but this could be another mongodb or cuda case where they have very strict licencing that doesn't apply to unfree. That's why I am getting clarification first.
> > 
> > 
> > Please check this site for further details:
> > [docs.eventsourcingdb.io/about-eventsourcingdb/licensing](https://docs.eventsourcingdb.io/about-eventsourcingdb/licensing/)
> 
> This tells you the licensing model, but not the actual license. I think we need to determine if there is an actual license or not? I would say try emailing them.

I have contact to the company producing this software. Since this is closed source, there is no general free license. Why should there be one? Without a license key which you can only buy the database has a hard cap at 25.000 events and won't save any more events.
