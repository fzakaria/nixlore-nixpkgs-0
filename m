From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cupy: 14.0.1 -> 14.1.1
Date: Tue, 11 Aug 2026 14:39:26 +0000
Message-ID: <551032.c5254646894@nixpkgs.nixlore.dev>
In-Reply-To: <551032@nixpkgs.nixlore.dev>
References: <551032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551032#issuecomment-5254646894
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 6 packages failing to build are vLLM and packages that depend on vLLM. Plus, vLLM is broken at the moment anyway.
