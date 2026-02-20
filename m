From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labrador: init at 0-unstable-2026-01-05
Date: Fri, 20 Feb 2026 00:39:28 +0000
Message-ID: <477199.c3930935853@nixpkgs.nixlore.dev>
In-Reply-To: <477199@nixpkgs.nixlore.dev>
References: <477199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477199#issuecomment-3930935853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 Thanks for the review. - In general, if I want to document how a package.nix is setup, and why, what's the best way please? Could I make a README.md in the folder? The reason I ask is that I'm working on packaging Performance Co Pilot ( [performancecopilot/pcp](https://github.com/performancecopilot/pcp?rgh-link-date=2026-01-06T16%3A51%3A18Z) ) and it's a bit of a nightmare. Anyone coming back to look in a couple of months will be very confused.

I would add comments to key lines that are not very intuitive and raise questions.
