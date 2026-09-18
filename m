From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: import upstream patch in the hope to fix unpacking flakyness
Date: Fri, 18 Sep 2026 00:18:55 +0000
Message-ID: <564332.c5723058225@nixpkgs.nixlore.dev>
In-Reply-To: <564332@nixpkgs.nixlore.dev>
References: <564332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564332#issuecomment-5723058225
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build-time `fonts.conf` is for tests. It doesn't fix _all_ the problems with missing fonts in tests, but it improves the situation a lot.
> 
> Runtime it is supposed to use the system or user `fonts.conf`

I argue it LibreOffice expected fonts should probably be installed but that's another discussion :p
