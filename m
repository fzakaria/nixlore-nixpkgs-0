From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/phpfpm: add support for LoadCredential
Date: Sun, 21 Sep 2025 20:34:11 +0000
Message-ID: <442340.r3250149187@nixpkgs.nixlore.dev>
In-Reply-To: <442340@nixpkgs.nixlore.dev>
References: <442340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442340#pullrequestreview-3250149187
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

please provide some documentation - i am extremely familiar with both systemd and php on nixos and yet i don't understand exactly what is going on here or how to use it

given the environment variable naming i would have thought this was using the systemd load credential functionality, but you're taking care of mounts and things like that yourself - this definitely needs docs please 🙇‍♂️
