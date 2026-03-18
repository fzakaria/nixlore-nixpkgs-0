From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libusb-package: hardcode library path
Date: Wed, 18 Mar 2026 15:22:04 +0000
Message-ID: <500849.r3968705261@nixpkgs.nixlore.dev>
In-Reply-To: <500849@nixpkgs.nixlore.dev>
References: <500849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500849#pullrequestreview-3968705261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, I think hexa would like us to reduce the patch size but that easily reducing a dep is also a win for me. I think we can keep it. Do we need to target staging due to the rebuilds?

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
