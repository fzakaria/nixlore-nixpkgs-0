From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter.allGrammars: exclude broken grammars
Date: Sat, 20 Dec 2025 15:10:10 +0000
Message-ID: <472705.c3677888555@nixpkgs.nixlore.dev>
In-Reply-To: <472705@nixpkgs.nixlore.dev>
References: <472705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472705#issuecomment-3677888555
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you update emacs packages to use allGrammars instead of builtGrammars? This way there's no need to filter there again.
