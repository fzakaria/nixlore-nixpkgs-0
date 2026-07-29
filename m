From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry
Date: Wed, 29 Jul 2026 08:52:57 +0000
Message-ID: <544083.c5115339111@nixpkgs.nixlore.dev>
In-Reply-To: <544083@nixpkgs.nixlore.dev>
References: <544083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544083#issuecomment-5115339111
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for bisecting.

This was already fixed upstream with https://github.com/python-poetry/poetry/pull/10994, see https://github.com/python-poetry/poetry/pull/10994#discussion_r3652767628 in particular.
