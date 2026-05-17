From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: gate CUDAToolkit_VERSION cmake flag on cudaSupport
Date: Sun, 17 May 2026 09:42:46 +0000
Message-ID: <521153.c4470188402@nixpkgs.nixlore.dev>
In-Reply-To: <521153@nixpkgs.nixlore.dev>
References: <521153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521153#issuecomment-4470188402
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks a lot, that's a nice catch.
I cherry-picked your commit and included it in https://github.com/NixOS/nixpkgs/pull/519925, so that it can be merged alongside the next update, directly into `master`. Closing this PR.
