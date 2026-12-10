From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctum: init at 5.6.0
Date: Thu, 10 Dec 2026 19:04:43 +0000
Message-ID: <592329.rc4877649589@nixpkgs.nixlore.dev>
In-Reply-To: <592329.patch.38c228a83338@nixpkgs.nixlore.dev>
References: <592329@nixpkgs.nixlore.dev> <592329.patch.38c228a83338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592329#discussion_r4877649589
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doctum/composer.lock b/pkgs/by-name/do/doctum/composer.lock

as you say, vendoring this file would not be ideal. Can we use the one in https://github.com/code-lts/doctum/blob/gh-pages/releases/5.6.0/composer.lock?
