From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Fri, 27 Feb 2026 06:37:42 +0000
Message-ID: <493244.c3971110386@nixpkgs.nixlore.dev>
In-Reply-To: <493244@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#issuecomment-3971110386
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried pinging one interface from the other (`ping 192.168.1.2 -I 192.168.1.1`, and v.v.) but it doesn't work. I'm not sure if this is supposed to work, but I expected to.

I'm trying to find an example to test if these interface are actually working as they should.
