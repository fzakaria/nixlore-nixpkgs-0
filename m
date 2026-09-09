From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS UDR nudr-handler.c udr_nudr_dr_handle_subscription_context denial of service
Date: Wed, 09 Sep 2026 20:20:08 +0000
Message-ID: <516457.c5608168078@nixpkgs.nixlore.dev>
In-Reply-To: <516457@nixpkgs.nixlore.dev>
References: <516457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516457#issuecomment-5608168078
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4410, open5gs/open5gs#4411 was fixed by cb628d1cec which is in v2.8.0, and both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
