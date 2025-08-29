From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup: make substituteInPlace require actual files
Date: Fri, 29 Aug 2025 17:01:58 +0000
Message-ID: <430492.c3237673241@nixpkgs.nixlore.dev>
In-Reply-To: <430492@nixpkgs.nixlore.dev>
References: <430492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430492#issuecomment-3237673241
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, this is causing me internal consternation. We have to be able to trust the labels, and I've never seen this sort of "cache pollution" yet.

I guess we *can* trust the labels - they told the truth! :)
