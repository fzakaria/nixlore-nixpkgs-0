From: "preprocessor" <preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-awesome: use installFonts
Date: Sun, 06 Sep 2026 18:13:09 +0000
Message-ID: <560619.c5561168216@nixpkgs.nixlore.dev>
In-Reply-To: <560619@nixpkgs.nixlore.dev>
References: <560619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560619#issuecomment-5561168216
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, somehow I didn't commit that line.

> Alternatively, set `dontInstallWebfonts` to silence this.

This was my chosen solution since only otf files are being installed.
