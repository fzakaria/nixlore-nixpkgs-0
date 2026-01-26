From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarnConfigHook: Couldn't find the binary git
Date: Mon, 26 Jan 2026 17:29:16 +0000
Message-ID: <483500.c3800784553@nixpkgs.nixlore.dev>
In-Reply-To: <483500@nixpkgs.nixlore.dev>
References: <483500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483500#issuecomment-3800784553
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then `git ls-remote` will fail due to lack of network connection in the sandbox.
