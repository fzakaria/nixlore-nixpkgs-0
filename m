From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: 10.4.6 -> 10.4.12
Date: Thu, 09 Jul 2026 11:32:13 +0000
Message-ID: <539921.c4924606021@nixpkgs.nixlore.dev>
In-Reply-To: <539921@nixpkgs.nixlore.dev>
References: <539921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539921#issuecomment-4924606021
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FMPOV these were the upstream reasons for why passthrough now fails:
- https://github.com/schollz/croc/issues/1148
- https://github.com/schollz/croc/pull/1150

Currently testing locally with `--no-local` for custom relay...
