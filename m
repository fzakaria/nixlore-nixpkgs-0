From: "LaurenceJJones" <LaurenceJJones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: cscli: no config file
Date: Wed, 10 Dec 2025 17:05:31 +0000
Message-ID: <469519.c3638093643@nixpkgs.nixlore.dev>
In-Reply-To: <469519@nixpkgs.nixlore.dev>
References: <469519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469519#issuecomment-3638093643
X-GitHub-Login: LaurenceJJones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the hints Laurence.
> Interesting that Prometheus are only used for that one command but good to know, thanks. 

Well it not only for that command, if you want to scrape metrics for Prometheus and Grafana then you can do, but without that then yes it only used for cscli metrics
