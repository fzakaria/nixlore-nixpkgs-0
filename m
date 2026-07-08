From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.6.3 -> 4.6.4
Date: Wed, 08 Jul 2026 10:30:40 +0000
Message-ID: <539206.c4913862749@nixpkgs.nixlore.dev>
In-Reply-To: <539206@nixpkgs.nixlore.dev>
References: <539206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539206#issuecomment-4913862749
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've switched to master and applied your patch.

Thanks! LGTM now.

> Yes, it reproduced again, I'm running nix-determinate on Ubuntu maybe that is the issue.

I've never used detnix myself, so I don't know exactly about the differences there, but yeah, sounds like this is the case here. Please let me know if you manage to reproduce this on upstream nix, either in a VM test or in a real deployment.
