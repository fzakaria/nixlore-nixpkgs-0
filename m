From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Mon, 27 Apr 2026 20:30:50 +0000
Message-ID: <513348.c4330246270@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4330246270
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would such an approach remove NixOS's uniqueness in regard to the large configuration.nix(5) and possibly improve the overall situation?

One of the reasons that it is nice to have everything in the same page manpage is because it makes searching very easily.

Also, I don't see why we need to workaround an issue considering it worked fine before, especially if this can be done with a flag or something.
