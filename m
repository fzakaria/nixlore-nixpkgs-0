From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: 0.10.1.1 -> 0.10.2
Date: Fri, 03 Oct 2025 08:02:48 +0000
Message-ID: <447722.c3364688250@nixpkgs.nixlore.dev>
In-Reply-To: <447722@nixpkgs.nixlore.dev>
References: <447722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447722#issuecomment-3364688250
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone got a better alternative than reverting https://github.com/NixOS/nixpkgs/commit/29c1e9e8b18198c2d7a4cb6db92758f7b08e66b8? I think it's valid to do so, and I'll report the blake3 v1.0.7 compatibility issue with Python 3.12 vLLM v0.10.2+CPU upstream?
