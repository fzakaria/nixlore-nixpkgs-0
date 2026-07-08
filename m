From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ltspice: fails to startup, module not found for forward 'cryptbase.SystemFunction036'
Date: Wed, 08 Jul 2026 16:13:57 +0000
Message-ID: <539593.c4916841694@nixpkgs.nixlore.dev>
In-Reply-To: <539593@nixpkgs.nixlore.dev>
References: <539593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539593#issuecomment-4916841694
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It works ! Sorry for marking this a bug 😅

dw, i do wonder what the most sensible way to automate this is. just deleting the prefix every time might break stuff in other ways as i don't know if userdata is stored in there under certain circumstances
