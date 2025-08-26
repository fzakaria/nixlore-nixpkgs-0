From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Tue, 26 Aug 2025 22:24:34 +0000
Message-ID: <437310.c3225919220@nixpkgs.nixlore.dev>
In-Reply-To: <437310@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#issuecomment-3225919220
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rharish101 you can try this branch out again. I've added the `services.crowdsec.hub.branch` option.
I've also added the `DynamicUser = true` option.
