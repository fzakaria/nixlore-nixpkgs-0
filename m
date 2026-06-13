From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergohaven-entropy: init at 0.3.1
Date: Sat, 13 Jun 2026 21:05:25 +0000
Message-ID: <531390.c4699789920@nixpkgs.nixlore.dev>
In-Reply-To: <531390@nixpkgs.nixlore.dev>
References: <531390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531390#issuecomment-4699789920
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing those up. The issue is that, unlike vial, entropy just isn't proven software yet: through no fault of its own it hasn't attracted enough attention to show us that it would be worth the very real build and caching costs. You are of course welcome to become a maintainer of vial and work on fixing its issues, should you desire to.

On an unrelated note.. Apologies if I've read this wrong, but I get the impression you might be using some level of AI in your messages. Is this the case? If so, please make sure you've read our AI policy (linked in the PR template you filled out.), especially if you've used it for code.
