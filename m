From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: digikam
Date: Thu, 23 Oct 2025 10:01:26 +0000
Message-ID: <454830.c3436098823@nixpkgs.nixlore.dev>
In-Reply-To: <454830@nixpkgs.nixlore.dev>
References: <454830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454830#issuecomment-3436098823
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably fixed by #453725. One of the reviewers mentioned version 8.8.0 does build against Qt 6.10 while 8.7.0 does not. (Haven't checked this myself yet)
