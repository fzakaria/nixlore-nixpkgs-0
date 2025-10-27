From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beammp-launcher: init at 2.7.0
Date: Mon, 27 Oct 2025 22:14:22 +0000
Message-ID: <439559.c3453528647@nixpkgs.nixlore.dev>
In-Reply-To: <439559@nixpkgs.nixlore.dev>
References: <439559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439559#issuecomment-3453528647
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage
> 
> > Crashes at startup on my system
> 
> [#439559 (comment)](https://github.com/NixOS/nixpkgs/pull/439559#issue-3376092770)
> 
> > BeamMP currently has some problems with their SSL certificates ([BeamMP/BeamMP-Launcher#186](https://github.com/BeamMP/BeamMP-Launcher/issues/186)), so, until things are fixed on their side, in order to test this program, you have to resort to a hack. The way I test is like this: [Andy3153/nixos-rice@78eddff](https://github.com/Andy3153/nixos-rice/commit/78eddffc7ddb76d112ce3a2f23ea7f0436d51566). Hashes might change for that cert.
> 
> Upstream problem. They gotta fix their SSL certs

Oh, missed that part. Thanks!
