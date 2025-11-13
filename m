From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: the app is not starting
Date: Thu, 13 Nov 2025 12:33:14 +0000
Message-ID: <461072.c3527605718@nixpkgs.nixlore.dev>
In-Reply-To: <461072@nixpkgs.nixlore.dev>
References: <461072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461072#issuecomment-3527605718
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please update your channel as d1d883129b193f0b495d75c148c2c3a7d95789a0 is from almost 2 months ago.
The launcher should work now with the last commit c2448301fb856e351aab33e64c33a3fc8bcf637d, so do: `$ nixos-rebuild switch --upgrade-all`
Then come back and tell if the problem persists.
