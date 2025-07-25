From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: 2.26.2 -> 2.27.6
Date: Fri, 25 Jul 2025 23:56:34 +0000
Message-ID: <427804.c3120717794@nixpkgs.nixlore.dev>
In-Reply-To: <427804@nixpkgs.nixlore.dev>
References: <427804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427804#issuecomment-3120717794
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage can you post the Torch build failure?

It seems to fail when building with too many cores... (probably OOMing)
