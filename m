From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.3.3 -> 1.6.0
Date: Tue, 31 Mar 2026 16:28:38 +0000
Message-ID: <450661.c4163893329@nixpkgs.nixlore.dev>
In-Reply-To: <450661@nixpkgs.nixlore.dev>
References: <450661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450661#issuecomment-4163893329
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For aarch64-darwin maybe skip `TestPasteItem/Multiple_Items_Copy_and_Paste` @rhoriguchi

This builds on my M2 MacBook Pro. So not sure why it does not on your system. Is the test maybe flaky? @Sigmanificient

---

**Edit** I've rebased on to master and built it 5 times and I'm not seeing the failure.
