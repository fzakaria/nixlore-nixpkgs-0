From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-tailscale-exporter: init at 0.2.5
Date: Sat, 18 Oct 2025 07:59:06 +0000
Message-ID: <453075.rc2441757559@nixpkgs.nixlore.dev>
In-Reply-To: <453075.rc2441530504@nixpkgs.nixlore.dev>
References: <453075@nixpkgs.nixlore.dev> <453075.rc2441530504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453075#discussion_r2441757559
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/tailscale.nix b/nixos/modules/services/monitoring/prometheus/exporters/tailscale.nix

I think you can't. I did a random sampling and as far as I could see, the exporter services had no maintainer declared
