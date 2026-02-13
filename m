From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages package set removal
Date: Fri, 13 Feb 2026 00:08:58 +0000
Message-ID: <489959.c3894073667@nixpkgs.nixlore.dev>
In-Reply-To: <489959@nixpkgs.nixlore.dev>
References: <489959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489959#issuecomment-3894073667
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignoring the consumers will result in eval breakage. Please remove them yourself so we can proceed with the work on `nodePackages`.
