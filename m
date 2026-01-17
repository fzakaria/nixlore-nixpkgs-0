From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/prometheus-varnish-exporter: Prometheus Varnish Exporter is using old `services.varnish.stateDir` option
Date: Sat, 17 Jan 2026 21:17:04 +0000
Message-ID: <480575.c3764352327@nixpkgs.nixlore.dev>
In-Reply-To: <480575@nixpkgs.nixlore.dev>
References: <480575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480575#issuecomment-3764352327
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened #481149 to fix this. Please let me know if this patch is not adequate for your needs. I have *not* added any NixOS tests for this, so regressions are possible.
