From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request to make Steam x86_64-linux package available to download on aarch64-linux
Date: Wed, 10 Dec 2025 00:56:43 +0000
Message-ID: <469326.c3634905633@nixpkgs.nixlore.dev>
In-Reply-To: <469326@nixpkgs.nixlore.dev>
References: <469326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469326#issuecomment-3634905633
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understood your issue, you can set `nixpkgs.config.allowUnsupportedSystem = true;` in your config.
