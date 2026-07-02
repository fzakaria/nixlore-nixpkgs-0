From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux: 3.7 -> 3.7b
Date: Thu, 02 Jul 2026 02:48:31 +0000
Message-ID: <537538.c4861732124@nixpkgs.nixlore.dev>
In-Reply-To: <537538@nixpkgs.nixlore.dev>
References: <537538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537538#issuecomment-4861732124
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failures appear to stem from libtmux and tmuxp with their tight coupling to the tmux version 😒
