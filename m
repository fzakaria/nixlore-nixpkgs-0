From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: Drop hardcoded default secret
Date: Fri, 20 Feb 2026 11:54:45 +0000
Message-ID: <484374.c3933602414@nixpkgs.nixlore.dev>
In-Reply-To: <484374@nixpkgs.nixlore.dev>
References: <484374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484374#issuecomment-3933602414
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the error message now is also quite bad, it took some searching to end up here and understand what's going on. Users less familiar with nixpkgs will not understand why their config suddenly broke.
