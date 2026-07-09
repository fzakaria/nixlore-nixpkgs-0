From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Thu, 09 Jul 2026 18:38:47 +0000
Message-ID: <539810.c4928385370@nixpkgs.nixlore.dev>
In-Reply-To: <539810@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#issuecomment-4928385370
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @caniko for your testing! I did some tests to and noticed the same issue where the keyring was not unlocked upon login (although I couldn't replicate the electron apps issue). I'm working on this already
