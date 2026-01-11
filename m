From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ctrl-os: handle team with external membership
Date: Sun, 11 Jan 2026 10:06:30 +0000
Message-ID: <478793.c3734346413@nixpkgs.nixlore.dev>
In-Reply-To: <478793@nixpkgs.nixlore.dev>
References: <478793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478793#issuecomment-3734346413
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm just wondering why the people inside the team don't retain maintainer status for packages that were maintained by the team before.

That's explicitly one of the possible outcomes. We just didn't want to add every maintainer to every package by default, because that would very likely leave us with a lot of maintainers who actually don't care about these packages.

Just let me know whom I should add as individual maintainers to the two packages that were maintained by the team before and I will happily do that :)
