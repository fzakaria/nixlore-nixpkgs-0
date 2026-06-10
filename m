From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update treesitter org and org-nvim grammars to maintained fork
Date: Wed, 10 Jun 2026 07:59:16 +0000
Message-ID: <530059.r4465728862@nixpkgs.nixlore.dev>
In-Reply-To: <530059@nixpkgs.nixlore.dev>
References: <530059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530059#pullrequestreview-4465728862
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you considered defining `org-nvim = org` by making the attrset recurisive or something like that? (perhaps making a that big attrset recursive has efficiency implications?)
