From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-i18nfield: 1.10.2 -> 1.11.0
Date: Wed, 24 Sep 2025 16:05:25 +0000
Message-ID: <440363.c3329689758@nixpkgs.nixlore.dev>
In-Reply-To: <440363@nixpkgs.nixlore.dev>
References: <440363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440363#issuecomment-3329689758
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, when I run it with 31 cores, the race is gone.... tried a handful other numbers, they all work. I only hit this with 32 cores, so far.
