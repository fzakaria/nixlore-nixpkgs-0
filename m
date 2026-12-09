From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove versioned wtforms from Python libraries
Date: Wed, 09 Dec 2026 11:54:45 +0000
Message-ID: <588387.c7550148043@nixpkgs.nixlore.dev>
In-Reply-To: <588387@nixpkgs.nixlore.dev>
References: <588387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588387#issuecomment-7550148043
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador This PR didn't break stuff, but https://github.com/NixOS/nixpkgs/pull/581494 did, I only made the breakage more explicit this way. In that case the primary motivation was to unbreak Canaille. It's difficult to never break anything else as collateral.
