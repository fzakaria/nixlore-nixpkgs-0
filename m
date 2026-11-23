From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maplibre-native: init at 0-unstable-2026-07-13
Date: Mon, 23 Nov 2026 18:00:01 +0000
Message-ID: <590987.r6026698363@nixpkgs.nixlore.dev>
In-Reply-To: <590987@nixpkgs.nixlore.dev>
References: <590987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590987#pullrequestreview-6026698363
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> We are packaging this older version for the sake of Martin, another MapLibre project that we already package. Once this is merged, I will adjust our Martin so it uses this rather than a pre-built binary.

To have dealt with martin recently, thanks for that 👍🏻 

> Finally, note I am setting meta.teams here to @NixOS/geospatial, since they maintain Martin, but I am making myself a maintainer since I am coordinating with upstream, and I don't want to dump a new package in someone else's lap unilaterally.

Perfect! It's better to be more than one to maintain, and at the same time, if you know upstream, it's good you stay involved too.

For the rest of the PR, I don't have much to say. I'm not really familiar with all these maplibre projects, but things looks good from my side.

Reviewed-by: autra <autra@users.noreply.github.com>
