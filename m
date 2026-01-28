From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.6 -> 1.3.7
Date: Wed, 28 Jan 2026 09:51:29 +0000
Message-ID: <484365.c3810201671@nixpkgs.nixlore.dev>
In-Reply-To: <484365@nixpkgs.nixlore.dev>
References: <484365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484365#issuecomment-3810201671
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the installation of shell completions in the latest force push. This should fix building issues on `aarch64-linux`.

I'm currently unable to investigate the building issues on `x86_64-darwin`. Would be happy if someone could investigate.
