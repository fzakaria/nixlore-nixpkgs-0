From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Tue, 21 Apr 2026 08:40:51 +0000
Message-ID: <512018.c4287114736@nixpkgs.nixlore.dev>
In-Reply-To: <512018@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#issuecomment-4287114736
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada I'd be curious to have your input on this. I've been running it for a couple of weeks now, and it seems to be working well. I think run0 is gaining traction, so it makes sense that we support it so that people have the option to remove sudo from their systems.

Hey @r-vdp, yes no problem, I will take a look later. Do you think we could push this after the cut-off for 26.05? I think it is coming closer and I want to avoid regression in the next release.
