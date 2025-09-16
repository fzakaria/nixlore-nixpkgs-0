From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsertrix-crawler: init at 1.12.4
Date: Tue, 16 Sep 2025 19:38:06 +0000
Message-ID: <441904.c3300100172@nixpkgs.nixlore.dev>
In-Reply-To: <441904@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904#issuecomment-3300100172
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What part of the packaging are you referring to? The browsertrix-crawler Dockerfile is only used for dependency management, it's not utilized for network or filesystem isolation.

Though if you do believe this is a bad idea to package, you can close the GitHub PR.
