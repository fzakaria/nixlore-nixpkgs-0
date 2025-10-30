From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Add splicing utilities
Date: Thu, 30 Oct 2025 21:22:35 +0000
Message-ID: <426889.c3470308413@nixpkgs.nixlore.dev>
In-Reply-To: <426889@nixpkgs.nixlore.dev>
References: <426889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426889#issuecomment-3470308413
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314

> @roberth can this be used to simplify Nix's packaging too?

These functions were adapted from https://github.com/NixOS/nix/pull/13073, so we can switch to these implementations instead. I'd recommend to do so in January, which is when we can forget about 25.05.
