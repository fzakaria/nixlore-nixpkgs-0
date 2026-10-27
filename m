From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activitywatch: 0.13.2 -> 0.14.2
Date: Tue, 27 Oct 2026 06:33:06 +0000
Message-ID: <578526.c6435428273@nixpkgs.nixlore.dev>
In-Reply-To: <578526@nixpkgs.nixlore.dev>
References: <578526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578526#issuecomment-6435428273
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah man, upstream fixed the `peewee` deps ([link](https://github.com/ActivityWatch/aw-core/blob/5d34ffeb47870d07baa55943cbba19cfe1fac67c/pyproject.toml#L25)) but `aw-client` still depends on `0.5.16` of `aw-core` :-/

Thanks a lot for your work!!
