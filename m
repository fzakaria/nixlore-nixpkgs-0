From: "AstroSnail" <AstroSnail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: editres: fails to fetch widget tree
Date: Thu, 20 Aug 2026 07:03:25 +0000
Message-ID: <554290.c5352548678@nixpkgs.nixlore.dev>
In-Reply-To: <554290@nixpkgs.nixlore.dev>
References: <554290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554290#issuecomment-5352548678
X-GitHub-Login: AstroSnail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the bug and arrived at 59d7f5577dffa8b3559d7b2c69d53081a6fe3ade (#483624).
