From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.bridges is broken
Date: Sat, 31 Jan 2026 23:42:29 +0000
Message-ID: <483785.c3829634612@nixpkgs.nixlore.dev>
In-Reply-To: <483785@nixpkgs.nixlore.dev>
References: <483785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483785#issuecomment-3829634612
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bridge in `nixosTests.networking.scripted.gre` is actually working, but the GRE tunnel is broken.
