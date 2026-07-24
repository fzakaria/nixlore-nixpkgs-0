From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librevna: init at 1.6.5
Date: Fri, 24 Jul 2026 09:23:25 +0000
Message-ID: <446590.c5068264994@nixpkgs.nixlore.dev>
In-Reply-To: <446590@nixpkgs.nixlore.dev>
References: <446590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446590#issuecomment-5068264994
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Think `git` was available in `relaxed` sandbox so we didn't catch that. As for qtsvg, I'm not sure but I moved it to native build inputs anyway.

i am also using relaxed sandbox, not sure why nixpkgs-review doesnt show it, relelaxed is same as sandbox = true, unless derivation asks for special permissions
