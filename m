From: "xyzst" <xyzst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: electron-35.7.1
Date: Wed, 16 Jul 2025 22:38:00 +0000
Message-ID: <425816.c3081541024@nixpkgs.nixlore.dev>
In-Reply-To: <425816@nixpkgs.nixlore.dev>
References: <425816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425816#issuecomment-3081541024
X-GitHub-Login: xyzst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran into this same issue today as well. Reviewed @stackptr link, appears release of `35.7.1` will be skipped completely. So need to use latest or next patch version -- [35.7.2](https://github.com/electron/electron/releases/tag/v35.7.2)
