From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kanata: using `configFile`; error: "Could not find the config file..."
Date: Wed, 20 Aug 2025 10:47:12 +0000
Message-ID: <434792.c3205545984@nixpkgs.nixlore.dev>
In-Reply-To: <434792@nixpkgs.nixlore.dev>
References: <434792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434792#issuecomment-3205545984
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work when you do configFile = "${. /qwerty.kbd}"?
Yes, it works! Thank you. I suggest adding this as example config.
