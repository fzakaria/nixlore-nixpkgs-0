From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyspray: remove directories with generated content
Date: Mon, 26 Oct 2026 20:31:08 +0000
Message-ID: <579383.c6426625891@nixpkgs.nixlore.dev>
In-Reply-To: <579383@nixpkgs.nixlore.dev>
References: <579383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579383#issuecomment-6426625891
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@irgolic since you were just here I noticed these directories should be removed too since the app will try to write here. Eventually I wish to build a NixOS module (WIP).

Does this look reasonable?
