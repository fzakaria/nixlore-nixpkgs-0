From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librewolf-bin-unwrapped: adopt, bump
Date: Fri, 02 Jan 2026 15:28:50 +0000
Message-ID: <475582.c3705587652@nixpkgs.nixlore.dev>
In-Reply-To: <475582@nixpkgs.nixlore.dev>
References: <475582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475582#issuecomment-3705587652
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updates provided by r-ryantm can appear fast, but that's not a guarantee and with browsers we need to ship them fast consistently.
> 
> The migration path for existing users would be the librewolf source package, that currently has two committers.

Which as mentioned above, is not getting updated on-time despite having two committers. 1-2 weeks or longer for a version bump is not what I would consider "consistently fast", especially for a browser, and they are also relying on r-ryantm or non-maintainers.

If consistency is really the point, then both librewolf and librewolf-bin should be removed from nixpkgs.
