From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add support connections via Multipath TCP
Date: Sat, 28 Mar 2026 15:14:41 +0000
Message-ID: <430438.c4148242815@nixpkgs.nixlore.dev>
In-Reply-To: <430438@nixpkgs.nixlore.dev>
References: <430438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430438#issuecomment-4148242815
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interested in seeing what others think of this.
> I do wonder if adding all possible features forks of nginx (there are three variants now to my knowledge: freenginx, nginx and angie) makes this module even more complicated and harder to maintain.

On the other hand, it makes it easier to configure the web server using a configuration file.
