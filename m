From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 29 Oct 2025 08:42:58 +0000
Message-ID: <450864.c3460395981@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#issuecomment-3460395981
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue that @emilazy pointed out: There is no clear process for addition of new members to teams anymore. Before, this required a pull request to the team-list, which allowed for discussion and a paper trail. Now? I'm not even sure. Do I just need to reach out to an existing maintainer of a team in some way, and they will just make a decision / add me ad-hoc on the GitHub side?

This seems wrong.

We will need to think about our workflows / processes for these cases - and then see whether we can still stick with the idea of syncing GitHub->Nixpkgs, I think.
