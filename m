From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: check for NULL after pool allocations
Date: Sun, 22 Nov 2026 09:37:55 +0000
Message-ID: <591635.r6011527105@nixpkgs.nixlore.dev>
In-Reply-To: <591635@nixpkgs.nixlore.dev>
References: <591635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591635#pullrequestreview-6011527105
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we are not gonna keep maintaining refind for upstream.

https://github.com/NixOS/nixpkgs/pull/588305#pullrequestreview-6006578638

@Scrumplex breaking changes are currently restricted on master right? so can we drop this after branchoff?
