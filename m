From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: add missing lib: gmp
Date: Sat, 13 Sep 2025 19:52:28 +0000
Message-ID: <442671.c3288778335@nixpkgs.nixlore.dev>
In-Reply-To: <442671@nixpkgs.nixlore.dev>
References: <442671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442671#issuecomment-3288778335
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we can skip ofborg for this somehow, seems like a simple change that cannot affect other packages and that was tested. Ofborg takes ages to even start running.
