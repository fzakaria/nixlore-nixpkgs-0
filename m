From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitsandbytes: fix cuda build
Date: Sun, 25 Jan 2026 03:43:18 +0000
Message-ID: <483507.c3795908004@nixpkgs.nixlore.dev>
In-Reply-To: <483507@nixpkgs.nixlore.dev>
References: <483507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483507#issuecomment-3795908004
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You had to patch both cuda_nvcc and cuda_crt? It’s good to know about this though since I’ll probably have to patch a bunch of stuff in cuda-legacy 🫩
