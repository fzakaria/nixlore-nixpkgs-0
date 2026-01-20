From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twemoji-color-font-src: init at 15.1.0
Date: Tue, 20 Jan 2026 00:02:48 +0000
Message-ID: <481749.c3770488217@nixpkgs.nixlore.dev>
In-Reply-To: <481749@nixpkgs.nixlore.dev>
References: <481749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481749#issuecomment-3770488217
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it has been improved; building the package pre-https://github.com/NixOS/nixpkgs/pull/110186 takes 7 minutes on the same laptop. Upstream didn't do anything about https://github.com/13rac1/twemoji-color-font/issues/83 so I think the situation is the same. Hydra is just slow.
