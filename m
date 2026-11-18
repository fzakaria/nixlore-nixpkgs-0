From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: skip gems in groups development and test
Date: Wed, 18 Nov 2026 11:37:18 +0000
Message-ID: <589651.c6977436698@nixpkgs.nixlore.dev>
In-Reply-To: <589651@nixpkgs.nixlore.dev>
References: <589651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589651#issuecomment-6977436698
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think that'd factor out the `runCommand` here, tho not yet so much the `groups` filter here, once that lands
