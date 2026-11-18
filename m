From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninja: add ninjaMinimal variant
Date: Wed, 18 Nov 2026 19:01:23 +0000
Message-ID: <582739.c6988545326@nixpkgs.nixlore.dev>
In-Reply-To: <582739@nixpkgs.nixlore.dev>
References: <582739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582739#issuecomment-6988545326
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I think this is valuable: 

Since a lot of the time ninja is used alongside meson to build various things. So this could be pretty valuable as it would reduce the build closure for a lot of packages inside nix
