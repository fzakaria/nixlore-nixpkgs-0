From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-texttospeech: 2.37.0 -> 2.38.0
Date: Mon, 09 Nov 2026 10:34:04 +0000
Message-ID: <571484.c6737851207@nixpkgs.nixlore.dev>
In-Reply-To: <571484@nixpkgs.nixlore.dev>
References: <571484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571484#issuecomment-6737851207
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what broke the package, some tests started failing: https://hydra.nixos.org/build/352502781
Probably some transitive dependency. This seems to fix it tho
