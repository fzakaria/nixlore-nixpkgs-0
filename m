From: "Lokito23" <Lokito23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/safeeyes: Fails on start, and refuses to restart
Date: Fri, 10 Oct 2025 11:03:01 +0000
Message-ID: <441562.c3389382785@nixpkgs.nixlore.dev>
In-Reply-To: <441562@nixpkgs.nixlore.dev>
References: <441562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441562#issuecomment-3389382785
X-GitHub-Login: Lokito23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The error says `Bad display name ""`. I think the services get started too early.

I'm pretty sure this was also happening with Plasma's Autostart, since I tried using Home Manager before, and it adds it to autostart. Might be misremembering though.
