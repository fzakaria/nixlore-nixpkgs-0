From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: init at 26.3.0
Date: Fri, 25 Sep 2026 22:29:08 +0000
Message-ID: <545022.c5840540685@nixpkgs.nixlore.dev>
In-Reply-To: <545022@nixpkgs.nixlore.dev>
References: <545022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545022#issuecomment-5840540685
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to admit, I'm surprised this PR was merged when https://github.com/NixOS/nixpkgs/pull/464408 does the same thing, but for both Linux and Darwin. I'm making a PR to add Linux support on top of this PR, but I think we could have worked together on this. Having only Darwin supports limits a significant subset of Nix users from using Crossover.

Just food for thought.. I recognise https://github.com/NixOS/nixpkgs/pull/464408 took a while to get going, though. I think I've got a fix for the license issue.
