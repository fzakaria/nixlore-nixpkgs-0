From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equibop: use electron 40
Date: Sat, 07 Mar 2026 05:53:02 +0000
Message-ID: <497140.c4015666525@nixpkgs.nixlore.dev>
In-Reply-To: <497140@nixpkgs.nixlore.dev>
References: <497140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497140#issuecomment-4015666525
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically smithay is more than "one compositor", but I agree. This'll break again when Electron 40 reaches EoL so I find it to be an unnecessary maintenance burden.
