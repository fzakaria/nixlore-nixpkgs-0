From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: Dashboard styles are destroyed after a server restart
Date: Thu, 06 Nov 2025 05:11:43 +0000
Message-ID: <458494.c3495101299@nixpkgs.nixlore.dev>
In-Reply-To: <458494@nixpkgs.nixlore.dev>
References: <458494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458494#issuecomment-3495101299
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to confirm, all your dashboard configuration is via the service's nix options, right?

Do you observe anything in the logs about the cache when you restart?
