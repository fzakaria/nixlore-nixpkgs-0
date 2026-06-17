From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add darwin platform
Date: Wed, 17 Jun 2026 21:33:15 +0000
Message-ID: <532747.c4735742633@nixpkgs.nixlore.dev>
In-Reply-To: <532747@nixpkgs.nixlore.dev>
References: <532747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532747#issuecomment-4735742633
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh Yeah, that latency almost certainly has nothing to do with the build.
You should lower your buffer size, most probably.
