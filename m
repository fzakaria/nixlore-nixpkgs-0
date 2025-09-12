From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: 0.26.0 -> 0.27.0
Date: Fri, 12 Sep 2025 08:30:39 +0000
Message-ID: <441830.r3215386487@nixpkgs.nixlore.dev>
In-Reply-To: <441830@nixpkgs.nixlore.dev>
References: <441830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441830#pullrequestreview-3215386487
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

Nice that we can get rid of a patch :).

I think I'm the only person that cares about the version check (karakeep-cli --version still outputs 0.25.0) so it might be time that we remove it.

Reviewed-by: tetov <tetov@users.noreply.github.com>
