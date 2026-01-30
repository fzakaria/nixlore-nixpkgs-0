From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: add eap tests
Date: Fri, 30 Jan 2026 10:39:59 +0000
Message-ID: <484773.r3727565060@nixpkgs.nixlore.dev>
In-Reply-To: <484773@nixpkgs.nixlore.dev>
References: <484773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484773#pullrequestreview-3727565060
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can't comment on the 802.1X part because I know very little about it.
The change looks good and the test are passing. I also checked that by moving the files or changing their permissions the `epaFiles` test fails, which is what we expect.
Thank you!

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
