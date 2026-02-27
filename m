From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskonaut-ng: init at 0.13.2
Date: Fri, 27 Feb 2026 11:26:25 +0000
Message-ID: <465532.r3866407167@nixpkgs.nixlore.dev>
In-Reply-To: <465532@nixpkgs.nixlore.dev>
References: <465532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465532#pullrequestreview-3866407167
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR doesn't build because current `version` is undefined in `tag = version`.
