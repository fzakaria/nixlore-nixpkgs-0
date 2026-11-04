From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] localstack: 4.13.0 -> 2026.8.2
Date: Wed, 04 Nov 2026 09:13:33 +0000
Message-ID: <582741.c6627129340@nixpkgs.nixlore.dev>
In-Reply-To: <582741@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741#issuecomment-6627129340
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @nolith, pinging you as a possible reviewer here: I see you'd contributed a [fix to Plux](https://github.com/localstack/plux/pull/46) previously, and had adapted the Plux derivation here. Once this is merged I hope to make a new Plux release that contains your fix, then also remove the workaround you needed to add here.
