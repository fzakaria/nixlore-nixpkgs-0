From: "DanielNoord" <DanielNoord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.opentelemetry-{api, instrumentation}: bump
Date: Thu, 07 May 2026 09:59:57 +0000
Message-ID: <498050.c4396121458@nixpkgs.nixlore.dev>
In-Reply-To: <498050@nixpkgs.nixlore.dev>
References: <498050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498050#issuecomment-4396121458
X-GitHub-Login: DanielNoord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CertainLach @natsukium Is there anything left here? The `urllib3` package isn't compatible with Python 3.14 and the `httpx` is using deprecated functions. We're also quite far behind now so it would be good to merge newer versions into `nixpkgs`.
