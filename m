From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: termius: not working after removing kwallet
Date: Wed, 22 Apr 2026 17:00:35 +0000
Message-ID: <512453.c4298273198@nixpkgs.nixlore.dev>
In-Reply-To: <512453@nixpkgs.nixlore.dev>
References: <512453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512453#issuecomment-4298273198
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my bad, my daemon not working because i not give to it `path = [ pkgs.pass pkgs.gnupg ];` after i fix it and test with libsecret  everything works

https://github.com/user-attachments/assets/e430e1fa-1d5b-4f07-ba05-8931125a171c
