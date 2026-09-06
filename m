From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: warn when both `services.dnsmasq` and `cfg.dns` are set
Date: Sun, 06 Sep 2026 10:02:55 +0000
Message-ID: <560221.c5558496332@nixpkgs.nixlore.dev>
In-Reply-To: <560221@nixpkgs.nixlore.dev>
References: <560221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560221#issuecomment-5558496332
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if we want to exclude them since there can be use cases where you'd want to use both together.
