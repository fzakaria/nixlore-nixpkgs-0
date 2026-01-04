From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.ajt-card-management: init at 25.10.14.0
Date: Sun, 04 Jan 2026 14:41:45 +0000
Message-ID: <459939.c3708144687@nixpkgs.nixlore.dev>
In-Reply-To: <459939@nixpkgs.nixlore.dev>
References: <459939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459939#issuecomment-3708144687
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is merged upstream, but I don't think I can apply the patch like normal as it deals with the fetching process unlink normal patches that work on source code after fetching. I think it would be good to remove the workaround after a new release.
