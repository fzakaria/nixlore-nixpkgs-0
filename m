From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.46-unstable-2024-08-04 -> 26.21.0401891
Date: Sun, 05 Apr 2026 02:34:31 +0000
Message-ID: <506169.c4188134500@nixpkgs.nixlore.dev>
In-Reply-To: <506169@nixpkgs.nixlore.dev>
References: <506169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506169#issuecomment-4188134500
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just discovered that I might need to start using ucodenix

Shouldn't [`hardware.cpu.amd.updateMicrocode`](https://search.nixos.org/options?channel=unstable&query=microcode&show=hardware.cpu.amd.updateMicrocode) suffice?
