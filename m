From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netwatch: 0.30.0 -> 0.35.3
Date: Sat, 10 Oct 2026 14:34:42 +0000
Message-ID: <572316.c6098591030@nixpkgs.nixlore.dev>
In-Reply-To: <572316@nixpkgs.nixlore.dev>
References: <572316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572316#issuecomment-6098591030
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy first contribution !

Thanks for doing the version bump and removing the broken test. I noticed something was off as netwatch wasn't autoupdating, but I haven't had the time to investigate since I started the uni.

The diff looks good, my only nitpick is that this PR sounds AI, but doesn't declares it. Please read the [automation/AI policy] and add the checkmark like all the other PRs. If you made your PR by hand, I'm sorry for the confusion. Please next time, keep the checkmark (;

Once this is sorted out, I will run some tests and then (hopefully) everything will be good and I will approve it.

[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
