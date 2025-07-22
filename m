From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web-unwrapped,desktop}: 1.11.105 -> 1.11.106
Date: Tue, 22 Jul 2025 15:57:25 +0000
Message-ID: <426596.r3043735106@nixpkgs.nixlore.dev>
In-Reply-To: <426596@nixpkgs.nixlore.dev>
References: <426596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426596#pullrequestreview-3043735106
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I re-tested with latest changes on x86_64-linux.

`element-desktop`: Can login, verify my session, send messages, change preferences.

`element-web`: Built and served locally via caddy. Logged into matrix.org homeserver and sent a message + changed preferences

Looks good to me, thanks!

Reviewed-by: jonhermansen <jonhermansen@users.noreply.github.com>
