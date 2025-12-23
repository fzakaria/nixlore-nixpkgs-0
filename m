From: "SpidFightFR" <SpidFightFR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop: 1.16.10 -> 1.17.5
Date: Tue, 23 Dec 2025 01:46:37 +0000
Message-ID: <471829.c3684752781@nixpkgs.nixlore.dev>
In-Reply-To: <471829@nixpkgs.nixlore.dev>
References: <471829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471829#issuecomment-3684752781
X-GitHub-Login: SpidFightFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good to me, will merge shortly. (I was worried about libsession-util-nodejs's yarn hash not being updated, but I verified that it was correct.)

Hello, thank you so much for your feedback! Indeed i tried my best to recursively search in the different archives, accordingly to the releases, thanks to the comments in the nixpkg file for session. To me they seem correct. But i might be mistaking, and i removed the yarn command because it seems session upstream doesn't rely on it now.

Best regards!
