From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] less: 679 -> 685
Date: Tue, 30 Dec 2025 21:58:36 +0000
Message-ID: <452499.c3700644759@nixpkgs.nixlore.dev>
In-Reply-To: <452499@nixpkgs.nixlore.dev>
References: <452499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452499#issuecomment-3700644759
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could add a `passthru.updateScript` if we started using https://github.com/gwsw/less to get the source, since releases are tagged with suffix `-rel`, see [v685-rel](https://github.com/gwsw/less/releases/tag/v685-rel).

Per their README, we shouldn't use their git repository as the source.
