From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastmail-desktop: switch to finalAttrs.contents and appimageTools.wrapType2
Date: Sat, 21 Nov 2026 23:39:19 +0000
Message-ID: <591353.r6008887573@nixpkgs.nixlore.dev>
In-Reply-To: <591353@nixpkgs.nixlore.dev>
References: <591353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591353#pullrequestreview-6008887573
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

finalAttrs.contents is similar to finalPackage. You don't need to set it yourself (you shouldn't)
