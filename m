From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 403 -> 404
Date: Sun, 14 Dec 2025 06:26:10 +0000
Message-ID: <466746.c3650316432@nixpkgs.nixlore.dev>
In-Reply-To: <466746@nixpkgs.nixlore.dev>
References: <466746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466746#issuecomment-3650316432
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also confused why fetcher does not try another `https://` fallback. Maybe because of `550` error.
