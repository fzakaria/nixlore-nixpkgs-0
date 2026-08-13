From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] free5gc: init; linuxKernel.packages.linux_6_6.gtp5g: init at 0.10.2
Date: Thu, 13 Aug 2026 08:39:21 +0000
Message-ID: <513782.c5278026696@nixpkgs.nixlore.dev>
In-Reply-To: <513782@nixpkgs.nixlore.dev>
References: <513782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513782#issuecomment-5278026696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If things have seperate repos they usually get separate derivativions in separate files. If they source is the same, we should share it if possible via a simple inherit.
