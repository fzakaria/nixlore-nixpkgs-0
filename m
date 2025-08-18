From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages_{11,12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Mon, 18 Aug 2025 21:16:50 +0000
Message-ID: <434827.c3198452602@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827#issuecomment-3198452602
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `libtensorflow` has been broken [for ages](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.libtensorflow.x86_64-linux/all), actually, and I don’t know exactly how to get what it provided out of the binary Python package, so I’ve just left it alone for now.
