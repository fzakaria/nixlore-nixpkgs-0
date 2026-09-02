From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: xla: update to llvm beyond 18
Date: Wed, 02 Sep 2026 19:43:17 +0000
Message-ID: <558504.c5515342193@nixpkgs.nixlore.dev>
In-Reply-To: <558504@nixpkgs.nixlore.dev>
References: <558504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558504#issuecomment-5515342193
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @whispersofthedawn . unfortunately clang 18 is the only officially supported version by xla upstream afaiu. i had prev tried upgrading as well but ran into issues. there is the option to rely on their downloaded hermetic clang version however
