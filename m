From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Mon, 22 Dec 2025 22:27:59 +0000
Message-ID: <452275.c3684406929@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3684406929
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks. It conforms to what I have in mind so thank you. I am happy to merge every change unrelated to helix (after a review of the goat @kimbergess). It might speed up the process if you take these commits in another PR we can merge.

As for the helix bits, it looks ok as well but I would need to test the update script. Also does this make available all grammars by default to helix ? Was it the case before this PR ? Would be interested in having feedback from helix users as well.

thanks for all the work.
