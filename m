From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: disable Blackwell GPU support to fix CUDA build
Date: Sun, 05 Oct 2025 23:01:32 +0000
Message-ID: <448965.r3302578103@nixpkgs.nixlore.dev>
In-Reply-To: <448965@nixpkgs.nixlore.dev>
References: <448965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448965#pullrequestreview-3302578103
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried bumping `cutlass` to `4.2.1` instead?
