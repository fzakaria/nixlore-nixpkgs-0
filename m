From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] threadcat: init at 0.1.2
Date: Wed, 20 May 2026 18:56:23 +0000
Message-ID: <513405.r4331190157@nixpkgs.nixlore.dev>
In-Reply-To: <513405@nixpkgs.nixlore.dev>
References: <513405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513405#pullrequestreview-4331190157
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Verified that converting a Mastodon thread to Markdown works
- Verified that the update script correctly updates from 0.1.1 to 0.1.2
- I'm a bit worried about the vendored aws-lc, but there doesn't seem to be an easy way to de-vendor it.
