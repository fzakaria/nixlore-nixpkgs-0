From: "SystematicError" <SystematicError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyschemes: unstable-2017-11-08 -> 0-unstable-2022-09-12
Date: Mon, 20 Apr 2026 06:10:52 +0000
Message-ID: <511645.c4278274774@nixpkgs.nixlore.dev>
In-Reply-To: <511645@nixpkgs.nixlore.dev>
References: <511645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511645#issuecomment-4278274774
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the build failures on Python 3.14 seem to be stemming from `deal-solver` (known failure https://github.com/NixOS/nixpkgs/issues/475732)
