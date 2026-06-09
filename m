From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: fix incorrectly using mkRenamedOptionModule in submodule
Date: Tue, 09 Jun 2026 12:29:38 +0000
Message-ID: <512107.c4659711876@nixpkgs.nixlore.dev>
In-Reply-To: <512107@nixpkgs.nixlore.dev>
References: <512107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512107#issuecomment-4659711876
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the acme module broke my config and there was no information on it in the release notes.

I don't recall ever seeing that notice during rebuilds but the option correctly forwarded the option value.
