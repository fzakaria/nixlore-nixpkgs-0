From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Tue, 26 Aug 2025 17:44:51 +0000
Message-ID: <435964.c3225131647@nixpkgs.nixlore.dev>
In-Reply-To: <435964@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#issuecomment-3225131647
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although we could merge now, since #436023 has to go through staging, I'd prefer to merge in a month or so.

There's no particular rush to get this merged as long as it lands in 25.11 so we can allow that release to be the transition period for downstream consumers before removing it completely.

Also it seems like the CI's checks will fail till the ruby changes pass through staging so there's that. 

> I would like to continue the discussion in https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2294682124, but I do not have time now. Will try to find some time in a few days.

+1 on continuing the conversation around the emacs team's next steps as I'm interested in further contributing to the maintainership of Emacs.
