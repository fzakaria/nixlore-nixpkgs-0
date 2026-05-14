From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: onionbalance via `services.tor`
Date: Thu, 14 May 2026 19:12:50 +0000
Message-ID: <519771.c4453929392@nixpkgs.nixlore.dev>
In-Reply-To: <519771@nixpkgs.nixlore.dev>
References: <519771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519771#issuecomment-4453929392
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ForgottenBeast, thanks for trying to support `onionbalance`, I'm just learning about it, so I may not have much help to provide you besides what's related to Nix/NixOS itself.
Concerning overstepping/lack-of-experience/LLM I can only provide you with a feedback upon seeing the code you came up with, so that I can understand better how it works, how correct it is and what it depends on.
So please feel entitled to open a PR and ping me, I'll review what I can, maybe help you to write a `nixosTests` to test `onionbalance` in a virtual network if you need such help. 
Hope it answers your hesitation, note that me being listed in `maintainers` is just to help people to know who to ping to get a review from someone knowing that part of the code, but in the end it does not grant me any authority on what's merged or not, I do no even have the commit bit on `nixpkgs`, so we'll eventually have to find someone who has it to merge the `onionbalance` integration.
Cheers.
