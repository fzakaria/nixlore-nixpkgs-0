From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Split silverbullet
Date: Tue, 21 Apr 2026 19:38:54 +0000
Message-ID: <511573.c4291290354@nixpkgs.nixlore.dev>
In-Reply-To: <511573@nixpkgs.nixlore.dev>
References: <511573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511573#issuecomment-4291290354
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an older PR https://github.com/NixOS/nixpkgs/pull/510825 that builds `silverbullet-cli` from source.

`silverbullet-server` seems unnecessary since server is assumed, similar to [`jellyfin`](https://search.nixos.org/packages?channel=unstable&query=jellyfin).
