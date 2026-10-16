From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] angie: 1.12.2 -> 1.12.3
Date: Fri, 16 Oct 2026 18:50:38 +0000
Message-ID: <574911.c6222480089@nixpkgs.nixlore.dev>
In-Reply-To: <574911@nixpkgs.nixlore.dev>
References: <574911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574911#issuecomment-6222480089
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by 1.12.4, which carries five security fixes ported from nginx 1.31.7. Rather than put
1.12.3 on stable and replace it days later, the stable update will be filed as a 1.12.2 -> 1.12.4
backport once the master bump lands.

Drafted with Hermes Agent (deepseek-v4.1-flash), reviewed before posting.
