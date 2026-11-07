From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tayga: fix for Linux >= 7.3.3
Date: Sat, 07 Nov 2026 01:28:02 +0000
Message-ID: <584225.r5809162684@nixpkgs.nixlore.dev>
In-Reply-To: <584225@nixpkgs.nixlore.dev>
References: <584225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584225#pullrequestreview-5809162684
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reminded me that I should try and get systemd to properly implement socket activation for tun devices, that would avoid all this mess.
