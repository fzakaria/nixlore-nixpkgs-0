From: "ssnoer" <ssnoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-sitelen-pona: init at 1.1.0
Date: Mon, 27 Apr 2026 11:41:36 +0000
Message-ID: <513522.c4326660053@nixpkgs.nixlore.dev>
In-Reply-To: <513522@nixpkgs.nixlore.dev>
References: <513522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513522#issuecomment-4326660053
X-GitHub-Login: ssnoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg seems to build and produce correct artifacts for linux and nixpkgs does not support fcitx5 on darwin, so OfBorg should not build that. As far as I see this can be merged, assuming I've not missed any other of conventions or other meta-related errors.

I also don't know whether this will be a part of 26.05, if somebody knows that, it would be nice if they could clarify.

Feel free to ask any questions or request changes if needed.
