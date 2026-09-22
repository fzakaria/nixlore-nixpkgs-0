From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] glibc: 2.42-84 -> 2.44-25
Date: Tue, 22 Sep 2026 08:10:08 +0000
Message-ID: <557451.c5773210358@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451#issuecomment-5773210358
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is upstream bug https://github.com/JuliaLang/julia/issues/62683, already fixed and backported to stable branches, we can carry these patches

I created a PR fetching those patches https://github.com/NixOS/nixpkgs/pull/565771
not sure whether julia-bin is affected or whether it should be included in this PR
