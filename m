From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Nixpkgs GitHub teams should match `lib.teams`
Date: Tue, 28 Oct 2025 16:56:41 +0000
Message-ID: <456365.c3457516263@nixpkgs.nixlore.dev>
In-Reply-To: <456365@nixpkgs.nixlore.dev>
References: <456365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456365#issuecomment-3457516263
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and it doesn’t make sense for `@NixOS/darwin-maintainers` to have a `lib.teams` entry. It’s a large team of people to be pinged for help with Darwin‐specific packaging/testing issues on GitHub

That's a very good point! I definitely agree it wouldn't be any more useful to have a lib.teams in its current state. So I guess darwin-maintainers will be added to the sync-excluded teams.
