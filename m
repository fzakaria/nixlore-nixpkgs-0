From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyinterp: init at 2025.8.1
Date: Thu, 28 Aug 2025 21:47:45 +0000
Message-ID: <437926.r3166634966@nixpkgs.nixlore.dev>
In-Reply-To: <437926@nixpkgs.nixlore.dev>
References: <437926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437926#pullrequestreview-3166634966
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good overall. I made a few minor comments.
Also, let's maybe conditionally skip the tests failing on `aarch64-linux`.
