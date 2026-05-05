From: "illia-bobyr" <illia-bobyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: 3.21.1 -> 3.22.0
Date: Tue, 05 May 2026 06:56:47 +0000
Message-ID: <513328.c4377132639@nixpkgs.nixlore.dev>
In-Reply-To: <513328@nixpkgs.nixlore.dev>
References: <513328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513328#issuecomment-4377132639
X-GitHub-Login: illia-bobyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the new release is indeed happening soon it probably is OK to leave it as is.
I just noticed a considerable number of `backport-xxx-to-release-25.11` branches when I was running `git pull` just now.
AFAIU, NixOS releases become deprecated as soon as the next one comes out, so the gain seems rather minimal.
