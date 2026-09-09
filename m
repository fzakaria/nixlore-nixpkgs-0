From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] umami: 3.2.0 -> 3.3.1
Date: Wed, 09 Sep 2026 10:25:55 +0000
Message-ID: <561276.c5600346749@nixpkgs.nixlore.dev>
In-Reply-To: <561276@nixpkgs.nixlore.dev>
References: <561276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561276#issuecomment-5600346749
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the two-factor tests are causing timeouts in hydra too: https://hydra.nixos.org/build/345001227/

I'll make a PR to disable them perhaps
