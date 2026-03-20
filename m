From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.11] jackett: 0.22.2390 -> 0.24.1066
Date: Fri, 20 Mar 2026 16:22:26 +0000
Message-ID: <478956.c4099374230@nixpkgs.nixlore.dev>
In-Reply-To: <478956@nixpkgs.nixlore.dev>
References: <478956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478956#issuecomment-4099374230
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can safely say that this doesn't break some one's specific torrent tracker integration with some app setup but

https://github.com/Jackett/Jackett?tab=readme-ov-file#supported-systems

This and the daily releases clearly indicate the version we have on stable is not meant to be run by anyone as of today.
