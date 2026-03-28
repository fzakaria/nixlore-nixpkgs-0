From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypdf: Possible infinite loop during recovery attempts in DictionaryObject.read_from_stream
Date: Sat, 28 Mar 2026 22:57:55 +0000
Message-ID: <504451.c4148966521@nixpkgs.nixlore.dev>
In-Reply-To: <504451@nixpkgs.nixlore.dev>
References: <504451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504451#issuecomment-4148966521
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/NixOS/nixpkgs/pull/501094
- https://github.com/NixOS/nixpkgs/pull/504529
- `pypdf{2,3}` should ideally be dropped, but there are still packages depending on them
