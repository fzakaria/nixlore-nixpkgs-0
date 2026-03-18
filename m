From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: Add environmentFiles option
Date: Wed, 18 Mar 2026 03:33:16 +0000
Message-ID: <500670.c4079386673@nixpkgs.nixlore.dev>
In-Reply-To: <500670@nixpkgs.nixlore.dev>
References: <500670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500670#issuecomment-4079386673
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather not have this option available and advertised as it's not the most optimal way of passing secrets to systemd services.
