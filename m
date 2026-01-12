From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/deshaw: handle team with external membership
Date: Mon, 12 Jan 2026 07:52:56 +0000
Message-ID: <478844.c3737273305@nixpkgs.nixlore.dev>
In-Reply-To: <478844@nixpkgs.nixlore.dev>
References: <478844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478844#issuecomment-3737273305
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My concern with this change is that many packages will be orphaned.

Yes, sure - the change as proposed is just for the case of "no reaction" (which would mean these packages are not actually maintained). Since you responded, you are clearly active - thus we'll not want to merge as is.

> Of the to-be-orphaned packages, here's a subset of packages (26/38) that are still of significance to us:
> [...]
> I propose retaining me and @de11n as maintainers for these packages and dropping for the rest.

Cool, will do that later!
