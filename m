From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.tensorrt-samples: init
Date: Sun, 11 Jan 2026 00:11:43 +0000
Message-ID: <478619.c3733724537@nixpkgs.nixlore.dev>
In-Reply-To: <478619@nixpkgs.nixlore.dev>
References: <478619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478619#issuecomment-3733724537
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified all 2490 tests produced by the gist I linked work on an x86_64-linux system with the `cuda` system feature and nix-required-mounts.

I similarly verified a huge number of tests for Jetson devices.
