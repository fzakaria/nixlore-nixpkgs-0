From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver-manager_6: include `watchdog`
Date: Wed, 11 Mar 2026 22:44:20 +0000
Message-ID: <498379.c4042710838@nixpkgs.nixlore.dev>
In-Reply-To: <498379@nixpkgs.nixlore.dev>
References: <498379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498379#issuecomment-4042710838
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

> Hmm, right. Sounds OK to me, except that maybe we'd better just include it unconditionally; I'm not sure 🤔 The watching also applies to some policy files, e.g. RPZs, by the way.

Changed it to unconditional!

> And I personally wouldn't use the parentheses, but that's not important at all.

They're gone :)
