From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] valkey: 8.1.6 -> 8.1.7
Date: Thu, 07 May 2026 03:24:59 +0000
Message-ID: <517516.r4241028309@nixpkgs.nixlore.dev>
In-Reply-To: <517516@nixpkgs.nixlore.dev>
References: <517516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517516#pullrequestreview-4241028309
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Also nit: git commit trailer lines should not break. Maybe just let it overflow the line limit, or `Not-cherry-picked-because: Unstable has 9.0.x`

(well theoretically you can prefix line continuations with a space email-style, but the CI script doesn't handle that...)
