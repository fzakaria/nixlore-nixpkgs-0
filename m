From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Thu, 02 Oct 2025 12:35:40 +0000
Message-ID: <447514.c3361019365@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3361019365
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can see that point too, yeah. I withdraw that particular suggestion. Maybe the following then:
> 
> 1. Anyone can make a github team with an "opaque" name (we can set a standard for what "opaque" means). Note that this is already the case, all NixOS org members can make new teams with whatever name they want;
> 
> 2. Naming teams after existing entities of any kind (non-profits, corporations, etc) requires explicit and separate SC approval.

I don't understand what this is going for. Imho, there is no need to make a difference between team-list and GitHub team. Currently, company teams are allowed in team-list, so they should be allowed in GitHub teams. I don't see the problem with that. (Edit: Ah, I see that Philip was against that in https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3352906139)

I *do* see the problem with allowing either of that in general, as outlined above.

Opaque names don't solve the problems that I mentioned with company teams: lack of ownership.

That's why I think these are two separate issues to discuss. Of course - they are not separate for you, because the tweag team is only interested in putting effort into the first issue (requesting teams for review), if the second issue is resolved in your favor (so that they can actually *use* it, too). Not easy ;)
