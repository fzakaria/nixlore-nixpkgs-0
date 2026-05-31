From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Refactor for performance & readability
Date: Sun, 31 May 2026 17:46:13 +0000
Message-ID: <525090.c4587541122@nixpkgs.nixlore.dev>
In-Reply-To: <525090@nixpkgs.nixlore.dev>
References: <525090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525090#issuecomment-4587541122
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I would have liked more than 9 hours to get a review on this, since I wrote and maintain this code.

@adisbladis If there is a performance problem caused by using `pipe` here, I'd like to know more about that. If there is a readability problem with the previous code, I'd like to hear about why it was causing issues rather than see it simply replaced.
