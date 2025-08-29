From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy/Procedure for additions to knownVulnerabilities with dependents
Date: Fri, 29 Aug 2025 21:40:38 +0000
Message-ID: <438361.c3238346534@nixpkgs.nixlore.dev>
In-Reply-To: <438361@nixpkgs.nixlore.dev>
References: <438361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438361#issuecomment-3238346534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be a no brainer if the package would still be build by hydra as otherwise for bigger builds we essentially force people out of the package as they sometimes cannot build the package on their hardware in a reasonable amount of time.
