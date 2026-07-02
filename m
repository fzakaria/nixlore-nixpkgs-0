From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lmstudio: fails to build on aarch64-darwin
Date: Thu, 02 Jul 2026 17:08:42 +0000
Message-ID: <537765.c4868455620@nixpkgs.nixlore.dev>
In-Reply-To: <537765@nixpkgs.nixlore.dev>
References: <537765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537765#issuecomment-4868455620
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I see unstable is on 4.16.2, so perhaps refresh and try again?

Just updated the lockfile, waiting for the rebuild.

In the meantime, I must clarify that I was, in fact, using [nixpkgs-weekly](https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/0.1") channel, where lmstudio is on `0.4.15` even.
