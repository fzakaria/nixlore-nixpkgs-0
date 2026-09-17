From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sigima: 1.1.6 -> 1.2.0
Date: Thu, 17 Sep 2026 06:18:39 +0000
Message-ID: <555290.c5709857870@nixpkgs.nixlore.dev>
In-Reply-To: <555290@nixpkgs.nixlore.dev>
References: <555290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555290#issuecomment-5709857870
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imincik this works with a simple addition of `__darwinAllowLocalNetworking = true;`, I've verified on a github actions macos runner.
