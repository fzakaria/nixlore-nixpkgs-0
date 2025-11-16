From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: galaxy-buds-client: built-in autostart option is broken
Date: Sun, 16 Nov 2025 11:47:58 +0000
Message-ID: <461887.c3538632280@nixpkgs.nixlore.dev>
In-Reply-To: <461887@nixpkgs.nixlore.dev>
References: <461887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461887#issuecomment-3538632280
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not solve your issue, but maybe helps in the meantime: I was using the app for a while and the last fully working version (admittedly did not check in the past half year) was in nixpkgs-2311.url = "github:nixos/nixpkgs/nixos-23.11"; I since then switched to the earbuds-rs deamon LiveBudsCli. Using the following commit github:JojiiOfficial/LiveBudsCli?rev=1690eab9116dc9fb576372a7cd234cc28de0a112

i used livebuds cli in the past but i found the daemon draining the battery pretty heavily due to some issue on my previous laptop so im avoiding it nyow
