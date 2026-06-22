From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl5Packages.ConfigIniFiles: 3.000003 -> 3.002000
Date: Mon, 22 Jun 2026 08:04:47 +0000
Message-ID: <532280.c4766176302@nixpkgs.nixlore.dev>
In-Reply-To: <532280@nixpkgs.nixlore.dev>
References: <532280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532280#issuecomment-4766176302
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> The PR's base branch is set to `master`, but this PR rebuilds all NixOS tests.
> 
> Please [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to [the right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions) (probably `staging-nixos`).

Could someone help me understand why would this change cause a nixos tests rebuild? And which branch is targeted for such changes? Historically, changes to this package in particular have always been made directly to `master`.
