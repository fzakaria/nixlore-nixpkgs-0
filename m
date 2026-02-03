From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Tue, 03 Feb 2026 00:49:41 +0000
Message-ID: <482166.c3838118331@nixpkgs.nixlore.dev>
In-Reply-To: <482166@nixpkgs.nixlore.dev>
References: <482166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482166#issuecomment-3838118331
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I need to add a section to the module that allows nodes to be created without also creating the server. Right now you have to have the server to make a node, which I don't think we want.
