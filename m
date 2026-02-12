From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-required-mounts: fix infinite recursion with userborn
Date: Thu, 12 Feb 2026 03:32:34 +0000
Message-ID: <488199.c3888480857@nixpkgs.nixlore.dev>
In-Reply-To: <488199@nixpkgs.nixlore.dev>
References: <488199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488199#issuecomment-3888480857
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In future we should revert this and refactor `hardware.graphics` and `hardware.nvidia` instead
