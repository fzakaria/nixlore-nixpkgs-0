From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_nvcc: patch math_functions.h signatures
Date: Mon, 26 Jan 2026 15:17:32 +0000
Message-ID: <484031.c3800125845@nixpkgs.nixlore.dev>
In-Reply-To: <484031@nixpkgs.nixlore.dev>
References: <484031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484031#issuecomment-3800125845
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This indeed fixes `bitsandbytes`' `configurePhase` with `cudaSupport` enabled.
