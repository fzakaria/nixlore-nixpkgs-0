From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: radicale: Should be packaged as Python library, rather than application, to allow adding plugins
Date: Wed, 20 Aug 2025 12:33:07 +0000
Message-ID: <433040.c3206123454@nixpkgs.nixlore.dev>
In-Reply-To: <433040@nixpkgs.nixlore.dev>
References: <433040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433040#issuecomment-3206123454
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but that's only because some plugins require poetry to run their tests. The same might be true for radicale. Which plugins do you have in mind?

Primarily https://github.com/modoboa/radicale-modoboa-auth-oauth2, packaged at https://gitlab.com/ntninja/modoboa-nixos/-/tree/main/overlay/python-pkgs/radicale-modoboa-auth-oauth2 .
