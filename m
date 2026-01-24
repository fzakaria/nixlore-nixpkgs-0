From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pawn-appetit: init at 0.11.0
Date: Sat, 24 Jan 2026 14:56:03 +0000
Message-ID: <483352.c3794773249@nixpkgs.nixlore.dev>
In-Reply-To: <483352@nixpkgs.nixlore.dev>
References: <483352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483352#issuecomment-3794773249
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose you can fix it by making the hash conditioned by the stdenv platform.
