From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: microcode-intel: Regression: Instant reboot on Core Ultra (Meteor Lake) with microcode 20260811 (rev 0x2a)
Date: Fri, 14 Aug 2026 08:53:04 +0000
Message-ID: <552588.c5291415965@nixpkgs.nixlore.dev>
In-Reply-To: <552588@nixpkgs.nixlore.dev>
References: <552588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552588#issuecomment-5291415965
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well you were faster than me! 😄 I was digging why my XPS 14 9440 started to blink its diagnostic LED and failed to boot on new generations, even though I downgrade the kernel version.
Yep, same here. Disabling microcode update made it boot without issues.
