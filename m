From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: goose-cli
Date: Tue, 07 Apr 2026 01:56:06 +0000
Message-ID: <507256.c4195997578@nixpkgs.nixlore.dev>
In-Reply-To: <507256@nixpkgs.nixlore.dev>
References: <507256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507256#issuecomment-4195997578
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In simple terms, this package has is so complex that the rust compiler gives up even with its sane defaults. However the fix it right in there. I will open a PR.
