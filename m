From: "millerjason" <millerjason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] neovim-unwrapped: 0.12.3 -> 0.12.4
Date: Tue, 07 Jul 2026 12:18:05 +0000
Message-ID: <539017.c4903700368@nixpkgs.nixlore.dev>
In-Reply-To: <539017@nixpkgs.nixlore.dev>
References: <539017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539017#issuecomment-4903700368
X-GitHub-Login: millerjason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> :thinking: the last vimacs commit was 10 years ago (designed for Vim 6 [according to the docs](https://github.com/andrep/vimacs/blob/7b8e297722d55089f0f0535fe6422533c98112fb/doc/vimacs.txt#L110)) and [the homepage is dead](https://www.algorithm.com.au/code/vimacs/).
> 
> Perhaps it's time to remove it from nixpkgs...
> 
> 
> 
> Does anyone still use it?
> 
> @millerjason as the maintainer, do you still care about this package?

You can remove this.

For anyone interested, I've migrated it to neovim at [neovimacs](https://github.com/millerjason/neovimacs.nvim).

Best, Jason
