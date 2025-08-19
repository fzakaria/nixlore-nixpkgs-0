From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton: 3.3.1 -> 3.4.0
Date: Tue, 19 Aug 2025 20:24:12 +0000
Message-ID: <432046.c3202112878@nixpkgs.nixlore.dev>
In-Reply-To: <432046@nixpkgs.nixlore.dev>
References: <432046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432046#issuecomment-3202112878
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After 4+ hours of compilation, I can confirm that `python3Packages.torch` builds with `cudaSupport = true`. I'm not sure we can feasibly test much more than that.
