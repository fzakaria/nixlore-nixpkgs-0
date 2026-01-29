From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: convert test to runTest and replace activationScript by systemd service
Date: Thu, 29 Jan 2026 21:48:49 +0000
Message-ID: <484412.r3725105911@nixpkgs.nixlore.dev>
In-Reply-To: <484412@nixpkgs.nixlore.dev>
References: <484412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484412#pullrequestreview-3725105911
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks @r-vdp for better integrating `services.transmission` into `systemd` and the NixOS test infrastructure .
Besides the `enable = false` this looks good to me.
