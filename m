From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vscode-diff-nvim: 1.6.2 -> 2.0.0-next.17
Date: Sat, 13 Dec 2025 22:23:03 +0000
Message-ID: <469866.c3649870010@nixpkgs.nixlore.dev>
In-Reply-To: <469866@nixpkgs.nixlore.dev>
References: <469866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469866#issuecomment-3649870010
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Should probably be updated in nixpkgs-update to be more lenient on what qualifies as pre-release.

No, the package update script needs to be fixed:

> This update was made based on information from passthru.updateScript.
