From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siomon: init at 0.2.2
Date: Wed, 18 Mar 2026 17:55:54 +0000
Message-ID: <501034.c4084511648@nixpkgs.nixlore.dev>
In-Reply-To: <501034@nixpkgs.nixlore.dev>
References: <501034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501034#issuecomment-4084511648
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not utilised `passthru.updateScript` before, so I do not believe I have anything to add in the sense of approval as these changes are outside of the things I know. You have sufficiently demonstrated the fact that the script seems to do what it is supposed to, at any rate, so I feel no need to retract the previous approval either.

To note, as far as I understand from [nixpkgs-update's maintainer FAQ](https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#nixpkgs-maintainer-faq) adding `passthru.updateScript` should not be strictly necessary to get r-ryantm to assist with keeping things up to date. OTOH, it should not do any harm to have.
