From: "quarterstar" <quarterstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawy: init at 1.0.0-alpha-unstable-2025-11-16
Date: Sun, 16 Nov 2025 12:17:35 +0000
Message-ID: <462071.c3538692878@nixpkgs.nixlore.dev>
In-Reply-To: <462071@nixpkgs.nixlore.dev>
References: <462071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462071#issuecomment-3538692878
X-GitHub-Login: quarterstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hey there, we are already working on this derivation in [this](https://github.com/Prayag2/drawy/pull/39) PR and I have approval from the project maintainer. Perhaps we should make the derivation use a GitHub fetcher for the derivation in the drawy repo?
> 
> It's not possible, as we don't accept input from derivation.

I see. In that case, I think we should try to keep the code identical and keep the src different. I will add some comments.
