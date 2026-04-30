From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nvbandwidth: init at 0.9
Date: Thu, 30 Apr 2026 15:15:19 +0000
Message-ID: <514881.c4353708096@nixpkgs.nixlore.dev>
In-Reply-To: <514881@nixpkgs.nixlore.dev>
References: <514881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514881#issuecomment-4353708096
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I would put things published by NVIDIA using or relating to CUDA in cudaPackages, if only to bring into scope all the CUDA packages for callPackage/our stdenv/helpers like cudaOlder, etc.
