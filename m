From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: cannot sign in
Date: Mon, 07 Sep 2026 13:32:43 +0000
Message-ID: <550217.c5571408867@nixpkgs.nixlore.dev>
In-Reply-To: <550217@nixpkgs.nixlore.dev>
References: <550217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550217#issuecomment-5571408867
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Pandapip1 ,
I am unfortunately unable to reproduce your issue. This might be a problem with your Firefox installation (which you are using for the OAuth2 authentication). Could you please try again with another Browser?

Are you running `element-desktop` from `nix shell` or `nix run`? Are you using `home-manager` to install `element-desktop`?
