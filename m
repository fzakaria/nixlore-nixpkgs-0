From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor: add upstream patch for shebangs
Date: Mon, 02 Nov 2026 19:30:44 +0000
Message-ID: <582369.c6586496676@nixpkgs.nixlore.dev>
In-Reply-To: <582369@nixpkgs.nixlore.dev>
References: <582369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582369#issuecomment-6586496676
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacefrogg I would like to see this personally now. If you think we should wait for another release (which can sometimes take many months), I can be okay to skip. Otherwise, I still wonder if adding `patches ? []` is a) valuable regardless or b) the wrong pattern for this wrapper.
