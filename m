From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-05-08
Date: Wed, 20 May 2026 11:33:29 +0000
Message-ID: <517946.c4497940572@nixpkgs.nixlore.dev>
In-Reply-To: <517946@nixpkgs.nixlore.dev>
References: <517946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517946#issuecomment-4497940572
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  `python3Packages.torchvision` won't accept the `.mpmath` upgrade
>       https://hydra.nixos.org/build/329161512/nixlog/1/tail
>       (not critical I guess, but a couple hundred jobs depend on it)
>       maintainer: @GaetanLepage

Thanks, I'll deal with it on `master`.
