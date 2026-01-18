From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: fix regressions after interface change
Date: Sun, 18 Jan 2026 13:46:35 +0000
Message-ID: <480872.c3765308155@nixpkgs.nixlore.dev>
In-Reply-To: <480872@nixpkgs.nixlore.dev>
References: <480872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480872#issuecomment-3765308155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I decided not to port the LLMNR enablement over, since it never gained widespread traction and is generally being phased out in favor of mDNS.

It is even recommended by Microsoft to disable it.
