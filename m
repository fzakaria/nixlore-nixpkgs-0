From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Thu, 26 Nov 2026 14:08:17 +0000
Message-ID: <573155.c7194329887@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#issuecomment-7194329887
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ERROR! Did not receive acknowledgement of child shutdown within 5 seconds, or another process awoke us

Hmm.  I hit this 1/2 times.  It's possible it's system instability on one of my builders.  We can see if it happens again on another machine.
