From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pob-redux: init at 0.9.2
Date: Wed, 02 Dec 2026 10:36:53 +0000
Message-ID: <595048.c7342728617@nixpkgs.nixlore.dev>
In-Reply-To: <595048@nixpkgs.nixlore.dev>
References: <595048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595048#issuecomment-7342728617
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202103653.vCdjfupgLUztnVH-M6l6BudtUGQfM7V0fEXdgUnbFS0@z>

@bddvlpr You'll need to write a custom script that can be run with the nixpkgs updater unfortunately. you just need to provide it as an update.sh script alongside your package
