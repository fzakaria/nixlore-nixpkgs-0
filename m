From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: migrate to pcre2
Date: Thu, 25 Jun 2026 15:03:22 +0000
Message-ID: <532594.c4800815170@nixpkgs.nixlore.dev>
In-Reply-To: <532594@nixpkgs.nixlore.dev>
References: <532594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532594#issuecomment-4800815170
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you figure out what pcre is used for in the first place? Its not listed in the readme under `Included libraries:`, a quick grep in the code for `pcre` came up empty, and i tried to build it it without and it still builds 

So im questioning how  this is even used :eyes:
