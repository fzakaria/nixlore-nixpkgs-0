From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cider-2: 4.0.0 -> 4.0.9.1
Date: Wed, 08 Jul 2026 10:10:08 +0000
Message-ID: <539223.c4913704120@nixpkgs.nixlore.dev>
In-Reply-To: <539223@nixpkgs.nixlore.dev>
References: <539223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539223#issuecomment-4913704120
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amadejkastelic I was hesitant to do it because it seems that the Cider team never used a hotfix version in the past. `4.0.9.1` was pushed to the repo 2h after `4.0.9`, which to me reads more as a oopsie. Besides, the application itself reports itself as `4.0.9` (without `.1`) so definitely not something usual.
> 
> WDYT?

I guess we can leave it for now and fix it if this occurs more often.
