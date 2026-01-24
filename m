From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp-cuda: add cuda specific derivation
Date: Sat, 24 Jan 2026 22:25:23 +0000
Message-ID: <482720.c3795642898@nixpkgs.nixlore.dev>
In-Reply-To: <482720@nixpkgs.nixlore.dev>
References: <482720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482720#issuecomment-3795642898
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading this. I am not sure this is needed. As it seems I can just use `pkgsCuda.llama-cpp` instead.

I think it is more a discoverability issue that this is not obvious from when using nixos.org search
