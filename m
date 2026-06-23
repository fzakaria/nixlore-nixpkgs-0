From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jack-client: init at 0.5.5
Date: Tue, 23 Jun 2026 20:41:29 +0000
Message-ID: <533115.c4783277408@nixpkgs.nixlore.dev>
In-Reply-To: <533115@nixpkgs.nixlore.dev>
References: <533115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533115#issuecomment-4783277408
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thunze Okay, since we can’t prove it’s working on Darwin I set `platforms = lib.platforms.linux;`. Please check.
