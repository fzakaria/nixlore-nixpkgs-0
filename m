From: "eaves-dropper" <eaves-dropper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireshark: doesn't allow capturing enp3s0 packets
Date: Fri, 12 Jun 2026 08:57:08 +0000
Message-ID: <530923.c4689325631@nixpkgs.nixlore.dev>
In-Reply-To: <530923@nixpkgs.nixlore.dev>
References: <530923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530923#issuecomment-4689325631
X-GitHub-Login: eaves-dropper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does it also happen when removing wireshark from environment.systemPackages? 

few days back I thought why keeping `wireshark` in `environment.systemPackages` when I already have the config enabled, but doing that removed my `wireshark` completely (I didn't find it inside my launcher, never checked commandline)
