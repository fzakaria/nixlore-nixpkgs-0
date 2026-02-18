From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] openvswitch: 3.6.1 -> 3.6.2
Date: Wed, 18 Feb 2026 12:50:09 +0000
Message-ID: <489828.c3920662826@nixpkgs.nixlore.dev>
In-Reply-To: <489828@nixpkgs.nixlore.dev>
References: <489828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489828#issuecomment-3920662826
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, we can also do a minor release first if you'd like to follow up with a backport.

I'm interested in squashing flaky tests, let me know if you need help. The package should already dump complete logs of failed tests at the end, which may help.
