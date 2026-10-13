From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions: 2.35.2 -> 2.35.3, 2.34.8 -> 2.34.9, 2.31.5 -> 2.31.6, 2.30.5 -> 2.30.6, 2.28.7 -> 2.28.8, 2.36pre20261010 -> 2.36pre20261013
Date: Tue, 13 Oct 2026 15:15:14 +0000
Message-ID: <573629.c6148811782@nixpkgs.nixlore.dev>
In-Reply-To: <573629@nixpkgs.nixlore.dev>
References: <573629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573629#issuecomment-6148811782
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git version doesn't build here because packaging expressions need to be adjusted. I'm inclined to let it break for now and fix afterwards after the actual stable versions are fine.
