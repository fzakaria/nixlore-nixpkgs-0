From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: patch CVE-2026-25154
Date: Mon, 09 Feb 2026 21:45:51 +0000
Message-ID: <488826.c3874035147@nixpkgs.nixlore.dev>
In-Reply-To: <488826@nixpkgs.nixlore.dev>
References: <488826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488826#issuecomment-3874035147
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If there is a cleaner way to do this, e.g. by still using fetchpatch somehow, please let me know.
> 
> `patchFlags`?

Thank you, that seems to work!
