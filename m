From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ada: add simdutf as build input
Date: Sat, 24 Jan 2026 00:06:10 +0000
Message-ID: <482746.c3793076129@nixpkgs.nixlore.dev>
In-Reply-To: <482746@nixpkgs.nixlore.dev>
References: <482746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482746#issuecomment-3793076129
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ada is only used by telegram-desktop and forks, so maybe we can target master? Not sure why ofborg is reporting huge amount of rebuilds.

It is used by nodejs since 7d59736e284f08c86a8196512b71dc50dde3d668, hence the mass rebuild
