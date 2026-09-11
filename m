From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.8.6 -> 2026.9.3
Date: Fri, 11 Sep 2026 13:43:24 +0000
Message-ID: <561305.c5635313867@nixpkgs.nixlore.dev>
In-Reply-To: <561305@nixpkgs.nixlore.dev>
References: <561305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561305#issuecomment-5635313867
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @konradmalik not sure about your approach, IMO this one is closer to upstream's intention that if the notification helper is not signed, then disable any notifications.

I was thinking more in terms of what would be easier to maintain. I think the patch can be brittle.
But I'm also fine with whatever others approve.
