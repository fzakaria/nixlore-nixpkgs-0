From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mealie: 2.8.0 -> 3.0.2
Date: Tue, 22 Jul 2025 07:30:06 +0000
Message-ID: <427176.c3101432002@nixpkgs.nixlore.dev>
In-Reply-To: <427176@nixpkgs.nixlore.dev>
References: <427176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427176#issuecomment-3101432002
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kuflierl Could you test building `pillow-heif` using this PR, see if that resolves #424448

LGTM, it builds and tests successfully with pillow-heif 1.0. This PR fixed it upstream: https://github.com/mealie-recipes/mealie/pull/5657
