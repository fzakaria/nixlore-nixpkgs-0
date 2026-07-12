From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDictionaries.ru-ru-mozilla: init at 0-unstable-2026-05-30
Date: Sun, 12 Jul 2026 11:28:13 +0000
Message-ID: <539007.c4951004455@nixpkgs.nixlore.dev>
In-Reply-To: <539007@nixpkgs.nixlore.dev>
References: <539007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539007#issuecomment-4951004455
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, this broke `rstudio`. See fix in https://github.com/NixOS/nixpkgs/pull/541017
Our logic is pretty bad and probably mostly unnecessary, so don't worry about it.
