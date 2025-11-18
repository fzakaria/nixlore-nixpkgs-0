From: "masrlinu" <masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptomator-cli: init at 0.6.2
Date: Tue, 18 Nov 2025 23:36:01 +0000
Message-ID: <462118.c3549888816@nixpkgs.nixlore.dev>
In-Reply-To: <462118@nixpkgs.nixlore.dev>
References: <462118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462118#issuecomment-3549888816
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works for me. Tried mounting a few vaults and everything ran as expected. It's great having this finally in nixpkgs.

And the funny thing is: I’m completely new to NixOS. I’ve only known it for about two months, and packaging this software in NixOS was so easy 😅

I used the free AI agent [Rovo Dev](https://support.atlassian.com/rovo/docs/install-and-run-rovo-dev-cli-on-your-device/).
Every day, I get 5,000,000 free credits to use with either GPT-5, Claude Sonnet 4, or Claude Sonnet 4.5 (Preview).

I started the agent in the nixpkgs folder and told it to create the `cryptomator-cli` package. I gave it the GitHub repo and told it to also look at the cryptomator package to see how it's done there. And the AI created the entire package on its own 😄

All I had to do was check the source code before making the PR — but everything was fine and it just worked 😅

The AI also helped me with other repositories, for example with [apx](https://github.com/NixOS/nixpkgs/pull/461436). Could somebody please commit it as well? It has already been approved by the package maintainer.
