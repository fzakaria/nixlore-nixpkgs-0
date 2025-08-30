From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-{unwrapped,desktop}: 4.9.0 -> 4.10.0
Date: Sat, 30 Aug 2025 09:20:41 +0000
Message-ID: <435511.c3239143151@nixpkgs.nixlore.dev>
In-Reply-To: <435511@nixpkgs.nixlore.dev>
References: <435511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435511#issuecomment-3239143151
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, looks like this is good to go now?

Yes, can be merged - the other libsoup2 comes from the usage of the `soup2-sys` cargo crate, which can't be easily removed
