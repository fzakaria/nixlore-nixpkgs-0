From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openhmd: unmaintained
Date: Tue, 23 Sep 2025 17:42:50 +0000
Message-ID: <445575.c3324972307@nixpkgs.nixlore.dev>
In-Reply-To: <445575@nixpkgs.nixlore.dev>
References: <445575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445575#issuecomment-3324972307
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When checking [commits to the openhmd driver in Monado](https://gitlab.freedesktop.org/monado/monado/-/commits/main/src/xrt/drivers/ohmd?ref_type=heads), most are unrelated or actually prepare exclusions for the driver. Given that most headsets supported by openhmd have other higher quality drivers, I think it would be okay to drop it from our Monado builds.
