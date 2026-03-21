From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Sat, 21 Mar 2026 09:11:03 +0000
Message-ID: <493229.c4102918619@nixpkgs.nixlore.dev>
In-Reply-To: <493229@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#issuecomment-4102918619
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run some more tests and what was not already failing on master is good. I also fixed the harmless error due to missing `<nixos-system>`.
