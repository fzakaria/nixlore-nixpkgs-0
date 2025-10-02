From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: rename romner-set to azey7f
Date: Thu, 02 Oct 2025 19:52:00 +0000
Message-ID: <444507.c3362712837@nixpkgs.nixlore.dev>
In-Reply-To: <444507@nixpkgs.nixlore.dev>
References: <444507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444507#issuecomment-3362712837
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For packages in `by-name` we could probably come up with something that uses touched files alongside package rebuilds, since we know everything in that by-name directory relates to a specific package.
