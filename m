From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: Add updateScript
Date: Tue, 10 Feb 2026 23:45:15 +0000
Message-ID: <486620.r3782188537@nixpkgs.nixlore.dev>
In-Reply-To: <486620@nixpkgs.nixlore.dev>
References: <486620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486620#pullrequestreview-3782188537
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This will not work due to your `upstreamVersion` split. `0.10.4` was recently tagged so perhaps you can just use it with the regular `version`?
