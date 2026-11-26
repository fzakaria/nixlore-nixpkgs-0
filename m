From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: fix patch hash
Date: Thu, 26 Nov 2026 07:31:10 +0000
Message-ID: <593423.c7185544142@nixpkgs.nixlore.dev>
In-Reply-To: <593423@nixpkgs.nixlore.dev>
References: <593423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593423#issuecomment-7185544142
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe nixpkgs-review(-gha) could help catch these errors in the future.

I think both me and @Moraxyc had the other hash in our stores. Classic nix fod issue. I should've reset the hash to empty to verify before merging.
