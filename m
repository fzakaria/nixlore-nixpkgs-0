From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openttd-nml: 0.8.0 -> 0.8.1, embed & check version
Date: Sat, 31 Jan 2026 00:00:30 +0000
Message-ID: <483475.r3731062138@nixpkgs.nixlore.dev>
In-Reply-To: <483475@nixpkgs.nixlore.dev>
References: <483475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483475#pullrequestreview-3731062138
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

Diff looks good, I see previously it printed "unkown" for `--version`, but it works now by writing to that `__version__.py` file.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
