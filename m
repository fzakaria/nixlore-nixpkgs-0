From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/lint: require to contain a colon with a whitespace
Date: Fri, 09 Jan 2026 11:09:21 +0000
Message-ID: <478326.c3728463625@nixpkgs.nixlore.dev>
In-Reply-To: <478326@nixpkgs.nixlore.dev>
References: <478326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478326#issuecomment-3728463625
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This script doesn't check for this situation. However, merge commits shouldn't appear in regular pull requests.

Makes sense. I think I had in the back of my mind that there was some discussion on using PRs to do the `staging -> master` merge.[^1]

[^1]: https://github.com/NixOS/org/issues/130#issuecomment-3004390494
