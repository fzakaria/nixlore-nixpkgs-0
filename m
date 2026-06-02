From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/weblate: local ssh wrapper points to store path of ssh binary
Date: Tue, 02 Jun 2026 15:13:26 +0000
Message-ID: <437065.c4603842488@nixpkgs.nixlore.dev>
In-Reply-To: <437065@nixpkgs.nixlore.dev>
References: <437065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437065#issuecomment-4603842488
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this again today, but weirdly the `/var/lib/weblate/ssh/bin-...` directory doesn't even exist this time eventhough it appears in the error message 😅
