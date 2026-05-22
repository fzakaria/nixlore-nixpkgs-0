From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: fix hevc10bit decoding toggle being silently ignored
Date: Fri, 22 May 2026 05:33:50 +0000
Message-ID: <520045.r4342741273@nixpkgs.nixlore.dev>
In-Reply-To: <520045@nixpkgs.nixlore.dev>
References: <520045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520045#pullrequestreview-4342741273
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems sound.
have these options been around for a stable change? if so I wonder if a notice would be appropriate given the behaviour change, even if from my understanding it'd take it from silently non functional to functional.
I'll leave that up to the authors sense, but something to consider.

Reviewed-by: fsnkty <fsnkty@users.noreply.github.com>
