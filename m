From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pipewire: pulseaudio socket owned by wrong group when systemWide = true
Date: Tue, 02 Dec 2025 05:36:49 +0000
Message-ID: <466987.c3600266876@nixpkgs.nixlore.dev>
In-Reply-To: <466987@nixpkgs.nixlore.dev>
References: <466987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466987#issuecomment-3600266876
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should

Pipewire upstream disagrees: https://gitlab.freedesktop.org/pipewire/pipewire/-/blob/master/src/daemon/systemd/system/pipewire-pulse.socket?ref_type=heads
