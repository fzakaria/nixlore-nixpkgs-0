From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.hq.sig7.se blocks connections due to overly strict rate limits
Date: Wed, 19 Nov 2025 13:31:25 +0000
Message-ID: <463147.c3552734736@nixpkgs.nixlore.dev>
In-Reply-To: <463147@nixpkgs.nixlore.dev>
References: <463147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463147#issuecomment-3552734736
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not to detract from your point, but for this specific example at least, per https://git.hq.sig7.se/:

> This site is for humans, not robots. Robots are strictly forbidden. Scraping, mass downloading, or otherwise offending IPs will be banned on an ongoing basis.

So I think they will block hydra anyway even if it uses less resources.
