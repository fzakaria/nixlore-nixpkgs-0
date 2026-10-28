From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Wed, 28 Oct 2026 13:54:13 +0000
Message-ID: <575985.c6470873397@nixpkgs.nixlore.dev>
In-Reply-To: <575985@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#issuecomment-6470873397
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blokyk I'm fine with leaving it as `jq` I just wanted to float `yq-go` as an option as it did what the shell script was trying to do, but as an ini parser. I'm not opposed to the shell script, it's just parsing ini felt safer long-term. Up to you.

--edit--

To further clarify, these were suggestions/questions not requirements.
