From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature: playwright chromium headless should include `cacerts` and `fontconfig`
Date: Wed, 21 Jan 2026 15:38:55 +0000
Message-ID: <481895.c3778942711@nixpkgs.nixlore.dev>
In-Reply-To: <481895@nixpkgs.nixlore.dev>
References: <481895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481895#issuecomment-3778942711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The normal one doesn't need UI, it loads headless with the correct args. You probably need to wrap it with fontconfig.
