From: "UnknownShadow200" <UnknownShadow200@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] classicube: 1.3.7 -> 1.3.8
Date: Mon, 23 Mar 2026 20:28:43 +0000
Message-ID: <502213.c4113505453@nixpkgs.nixlore.dev>
In-Reply-To: <502213@nixpkgs.nixlore.dev>
References: <502213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502213#issuecomment-4113505453
X-GitHub-Login: UnknownShadow200
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor thing, but note ClassiCube 1.3.8 does not use curl anymore. (It will still use OpenSSL for fallback SSL certificate validation though)
