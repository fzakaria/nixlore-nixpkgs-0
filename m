From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/github-teams.json: Automated sync
Date: Sat, 07 Feb 2026 12:26:04 +0000
Message-ID: <484130.c3864413658@nixpkgs.nixlore.dev>
In-Reply-To: <484130@nixpkgs.nixlore.dev>
References: <484130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484130#issuecomment-3864413658
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this workflow is going to be repeatedly blocked on external changes I think it needs a rethink.

I agree that this taking a while isn't great, but I do like how we can detect problems like this. I just reached out to @Ericson2314, who confirmed that it was an oversight that lovesegfault wasn't added to the website. I now took care of it in https://github.com/NixOS/nixos-homepage/pull/1950, so this is unblocked now :)
