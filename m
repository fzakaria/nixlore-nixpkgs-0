From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.90.8 -> 1.90.9
Date: Tue, 16 Dec 2025 11:09:23 +0000
Message-ID: <465025.c3659999102@nixpkgs.nixlore.dev>
In-Reply-To: <465025@nixpkgs.nixlore.dev>
References: <465025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465025#issuecomment-3659999102
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this update broke tests on hydra, for both aarch64- and x86_64-darwin

I can confirm though that they do pass locally on aarch64-darwin...
