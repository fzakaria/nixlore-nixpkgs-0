From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: Add option to setup extra domains
Date: Thu, 03 Sep 2026 15:39:54 +0000
Message-ID: <557182.c5528186937@nixpkgs.nixlore.dev>
In-Reply-To: <557182@nixpkgs.nixlore.dev>
References: <557182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557182#issuecomment-5528186937
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module already "wraps" nginx and there is a bit of logic which this abstracts away a few details; I can see this being useful. I also don't think this adds very much complexity at all.
