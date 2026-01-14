From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertubePlugins, peertubePlugins.akismet: init
Date: Wed, 14 Jan 2026 17:32:01 +0000
Message-ID: <474874.c3750737316@nixpkgs.nixlore.dev>
In-Reply-To: <474874@nixpkgs.nixlore.dev>
References: <474874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474874#issuecomment-3750737316
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why make `peertubePlugins` before the nixos module has support for plugins? It seems like it could confuse people.
