From: "DeimElias" <DeimElias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-zj-58: 2018-02-2 -> 0-unstable-2019-04-28
Date: Wed, 22 Oct 2025 02:43:30 +0000
Message-ID: <452734.c3430284813@nixpkgs.nixlore.dev>
In-Reply-To: <452734@nixpkgs.nixlore.dev>
References: <452734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452734#issuecomment-3430284813
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really need the unstable tag in the package version? I have tested this driver with at least 10 different thermal printers, all of which worked successfully.  The last change to the package was 6 years ago, and it is unlikely to receive another update (because CUPS will "soon" break support for this kind of driver)
