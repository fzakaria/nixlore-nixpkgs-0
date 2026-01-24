From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.1.87 -> 0.1.88
Date: Sat, 24 Jan 2026 23:52:34 +0000
Message-ID: <483133.c3795711631@nixpkgs.nixlore.dev>
In-Reply-To: <483133@nixpkgs.nixlore.dev>
References: <483133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483133#issuecomment-3795711631
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! Thank you so much for updating this package!

I know I'm late to the party - the PR was merged yesterday -, but I'm wondering whether it's possible to set the option "Check for Updates" to false in the application settings via our installation process.

https://github.com/user-attachments/assets/9ed51f52-90aa-4301-a927-0248982fbf41

This way, the tedious version check reminder - that is not actionable as we can't directly do anything about it - wouldn't pollute the terminal, e.g.

> A new version of fresh is available: 0.1.77 -> 0.1.88
> Download from: https://github.com/sinelaw/fresh/releases/tag/v0.1.88
