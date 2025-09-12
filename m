From: "longregen" <longregen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Fri, 12 Sep 2025 07:57:50 +0000
Message-ID: <429117.c3284191852@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3284191852
X-GitHub-Login: longregen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the suggestion @stapelberg! Now that #441776 was merged, can you test once more?

I was experiencing the same problem; it worked for me yesterday 😃! I use `cudaCapabilities = ["8.9"]`
