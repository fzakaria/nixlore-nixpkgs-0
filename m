From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Allow null values for publicKey and privateKeyFile
Date: Mon, 24 Nov 2025 19:21:53 +0000
Message-ID: <464064.c3572357820@nixpkgs.nixlore.dev>
In-Reply-To: <464064@nixpkgs.nixlore.dev>
References: <464064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464064#issuecomment-3572357820
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i just realized that this doesnt fully solve the original problem that i had. i want to use the nixos module with the radicle cli by setting $RAD_HOME to /var/lib/radicle/
