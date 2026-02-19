From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: Download translations from release
Date: Thu, 19 Feb 2026 10:19:57 +0000
Message-ID: <491350.c3926225172@nixpkgs.nixlore.dev>
In-Reply-To: <491350@nixpkgs.nixlore.dev>
References: <491350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491350#issuecomment-3926225172
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's preferred to built from source as much as possible. I did not see any other way to get the crowdin translations without an api key, so we have to pull the release build for that but for everything else I would keep the build as is.
