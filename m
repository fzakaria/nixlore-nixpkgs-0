From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: 0.7.2 -> 0.8.0
Date: Wed, 11 Nov 2026 08:50:08 +0000
Message-ID: <584599.c6791440598@nixpkgs.nixlore.dev>
In-Reply-To: <584599@nixpkgs.nixlore.dev>
References: <584599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584599#issuecomment-6791440598
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke pipewire: https://hydra.lossy.network/build/6969500/nixlog/9

>  both API and ABI updates

Probably not a good fit for breaking changes freeze.
