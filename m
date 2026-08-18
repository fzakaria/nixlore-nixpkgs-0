From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: do not allow lossy silent downgrades
Date: Tue, 18 Aug 2026 14:38:45 +0000
Message-ID: <550497.r4962302305@nixpkgs.nixlore.dev>
In-Reply-To: <550497@nixpkgs.nixlore.dev>
References: <550497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550497#pullrequestreview-4962302305
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if you downgrade? Does it start from a clean slate? Does it allow upgrading again? What are the downsides?

State should never be lost. Browsers are very initimate pieces of modern life.
