From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] linphone: fix sdk hash
Date: Tue, 16 Dec 2025 15:56:58 +0000
Message-ID: <471087.c3661256994@nixpkgs.nixlore.dev>
In-Reply-To: <471087@nixpkgs.nixlore.dev>
References: <471087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471087#issuecomment-3661256994
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would lean towards no, because presumably the old hash is just as likely to randomly work as the new one? It seems better to just wait for a proper fix.
