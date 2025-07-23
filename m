From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kavita: 0.8.5.11 -> 0.8.7
Date: Wed, 23 Jul 2025 08:01:22 +0000
Message-ID: <427104.c3106375597@nixpkgs.nixlore.dev>
In-Reply-To: <427104@nixpkgs.nixlore.dev>
References: <427104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427104#issuecomment-3106375597
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently I requested you a review! Dummy me... I was on the phone yesterday, and surely I misclicked.

I do agree with you. I also don't think we need the restore-migrations patch because there is a big version difference between the one we're updating to and the one in nixpkgs, and the tendency from Kavita's devs to refactor older code, which makes it harder and harder to move from an older version to the latest.
