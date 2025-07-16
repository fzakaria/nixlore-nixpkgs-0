From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: fix webkit build
Date: Wed, 16 Jul 2025 13:41:55 +0000
Message-ID: <425767.r3025111761@nixpkgs.nixlore.dev>
In-Reply-To: <425767@nixpkgs.nixlore.dev>
References: <425767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425767#pullrequestreview-3025111761
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm this works nicely. Good for me (though on the long term wouldn't it be better to copy/paste the whole derivation since anyway we pin an older version here? this way we are resilient to changes in the original derivation).

Reviewed-by: tobiasBora <tobiasBora@users.noreply.github.com>
