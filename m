From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: 0.15.0 -> 0.16.0; yt-dlp: 2026.07.04 -> 2026.08.19
Date: Thu, 20 Aug 2026 15:58:13 +0000
Message-ID: <554482.c5358430876@nixpkgs.nixlore.dev>
In-Reply-To: <554482@nixpkgs.nixlore.dev>
References: <554482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554482#issuecomment-5358430876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is there a `.so` on darwin?

I stopped questioning that and just fixed the rpath of the file and now the tests run through.
