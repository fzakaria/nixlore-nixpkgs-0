From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python314Packages.pyoxipng
Date: Mon, 19 Oct 2026 11:13:52 +0000
Message-ID: <571539.c6265891913@nixpkgs.nixlore.dev>
In-Reply-To: <571539@nixpkgs.nixlore.dev>
References: <571539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571539#issuecomment-6265891913
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

smoked-salmon has been updated to 0.19.0. This version no longer includes the broken pyoxipng dependency. 

So the broken build of pyoxipng still remains, but at least smoked-salmon is no longer broken because of it.
