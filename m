From: "podocarp" <podocarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] speedtest-ookla-exporter: init at 1.1.4 + nixos/prometheus-exporters: init speedtest-ookla-exporter
Date: Sat, 01 Aug 2026 05:06:56 +0000
Message-ID: <467982.c5149916954@nixpkgs.nixlore.dev>
In-Reply-To: <467982@nixpkgs.nixlore.dev>
References: <467982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982#issuecomment-5149916954
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually taking another look, this package seems unmaintained too.. Issues like https://github.com/caarlos0/speedtest-exporter/issues/15 don't seem very promising...

I have done the responsible thing and tried to fix the OOM. I have deployed it and I will wait for a day or so, if it works I will submit a PR with version bump.
