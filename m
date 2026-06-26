From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Fri, 26 Jun 2026 09:57:21 +0000
Message-ID: <535319.c4808486205@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-4808486205
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nitpick, I don't know if it's required but you could squash/rebase your refactor commits into one, that makes it a little cleaner here.

@skowalak yes, but I'd like to keep those commits for the time being in order to simplify the reviewing process:
Instead of reviewing one big commit you can read each commit step by step and see what kind of changes have been made. However, I can squash them _at the end_ if it's wanted _after_ it has been fully approved.
