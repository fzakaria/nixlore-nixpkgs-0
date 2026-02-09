From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.pikepdf: Unnecessary dependencies on mupdf
Date: Mon, 09 Feb 2026 01:22:10 +0000
Message-ID: <488534.c3868798326@nixpkgs.nixlore.dev>
In-Reply-To: <488534@nixpkgs.nixlore.dev>
References: <488534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488534#issuecomment-3868798326
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to accept a PR adding a `withMupdf` argument on unstable but we shouldn't change the behavior on 25.11.
