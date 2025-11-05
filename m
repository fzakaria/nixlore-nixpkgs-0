From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Wed, 05 Nov 2025 20:30:25 +0000
Message-ID: <458786.c3493248564@nixpkgs.nixlore.dev>
In-Reply-To: <458786@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786#issuecomment-3493248564
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The last successful build for openroad on aarch64-linux was in 2023-03-27: https://hydra.nixos.org/build/311798039, so this can be ignored. This smells like an upstream issue, assuming math (and due to this synthesis) behaves the same on all architectures.
> 
> I can take a look at the Darwin failures. Can you link the build logs somewhere?

Yes, let's forget about the failing ARM build.
The darwin failures are unrelated too.
