From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: fix tests by running against the release timestamp
Date: Tue, 03 Nov 2026 13:32:30 +0000
Message-ID: <582577.c6605171605@nixpkgs.nixlore.dev>
In-Reply-To: <582577@nixpkgs.nixlore.dev>
References: <582577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582577#issuecomment-6605171605
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue exists in 26.05. I've added the backport label. The commit applies cleanly and fixes the issue there as well.
