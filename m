From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: 0.41.0 -> 0.42.0
Date: Thu, 05 Nov 2026 17:58:40 +0000
Message-ID: <583691.c6665317305@nixpkgs.nixlore.dev>
In-Reply-To: <583691@nixpkgs.nixlore.dev>
References: <583691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583691#issuecomment-6665317305
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MPV 0.42 now has a new `libcurl` based http/https backend that will have to be accounted for.

See
- https://github.com/mpv-player/mpv/pull/17879
