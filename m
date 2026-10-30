From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: fails to launch due to `bad option: --disable-gpu-compositing`
Date: Fri, 30 Oct 2026 16:57:01 +0000
Message-ID: <580620.c6528437054@nixpkgs.nixlore.dev>
In-Reply-To: <580620@nixpkgs.nixlore.dev>
References: <580620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580620#issuecomment-6528437054
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I'm on the latest unstable and everything is working as expected. Does running this work for you? 

`nix run github:NixOS/nixpkgs/nixos-unstable#heroic`
