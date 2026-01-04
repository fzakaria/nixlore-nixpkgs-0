From: "kusold" <kusold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tailscale-services: init Tailscale Service configuration module
Date: Sun, 04 Jan 2026 16:53:32 +0000
Message-ID: <465512.c3708245385@nixpkgs.nixlore.dev>
In-Reply-To: <465512@nixpkgs.nixlore.dev>
References: <465512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465512#issuecomment-3708245385
X-GitHub-Login: kusold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added @Dan-Theriault to the maintainers list to reduce the "bus" problem. He also maintains `tailscale-auth` so it is seems like a good fit to me. Thank you for the offer to help Dan!

I also learned that I needed to add modules to the `module-list.nix` in order to make them available in nixpkgs.

The force-push was to rename commits because I keep forgetting to adhere to the commit message linting standard.
