From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedtest-tracker: 1.14.6 -> 1.15.1
Date: Wed, 04 Nov 2026 13:40:27 +0000
Message-ID: <583189.c6632145484@nixpkgs.nixlore.dev>
In-Reply-To: <583189@nixpkgs.nixlore.dev>
References: <583189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583189#issuecomment-6632145484
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I don't know how I can add you as a reviewer and add tags.

Happened automatically. ;)

> Should I do more than just a build?

Yes, it would be nice if you could also test this. I assume you have some kind of deployment of speedtest-tracker, right? Maybe a nix flake? You can apply this to your configuration (for example via an overlay) and deploy it to see if it works as intended.
