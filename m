From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: mark insecure
Date: Sun, 24 May 2026 23:11:32 +0000
Message-ID: <523800.r4353556841@nixpkgs.nixlore.dev>
In-Reply-To: <523800@nixpkgs.nixlore.dev>
References: <523800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523800#pullrequestreview-4353556841
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for giving it a try.
The last bump has proven to be very cumbersome.
@CertainLach has been working on it for several weeks on https://github.com/NixOS/nixpkgs/pull/498040, so we might want to keep the effort there.
Have you looked into bumping the CUDA deps? I'd be very surprised if none of them has changed.
