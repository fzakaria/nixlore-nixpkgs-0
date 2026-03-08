From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Sun, 08 Mar 2026 10:37:54 +0000
Message-ID: <493244.c4018810982@nixpkgs.nixlore.dev>
In-Reply-To: <493244@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#issuecomment-4018810982
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I like adding more stuff to the `networking.` namespace (and scripted networking in particular), but it's fairly analogous to macvtap / macvlan, so shouldn't increase the debt much. So whatever.
