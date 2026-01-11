From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kdePackages: Gear 25.08.1 -> 25.08.2
Date: Sun, 11 Jan 2026 10:19:13 +0000
Message-ID: <450440.c3734358876@nixpkgs.nixlore.dev>
In-Reply-To: <450440@nixpkgs.nixlore.dev>
References: <450440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450440#issuecomment-3734358876
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a very limited amount of libphonenumber users and it hard requires boost, so I don't see why this is a problem. You're welcome to try and replace it with a smaller build of boost, I guess.
