From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs-reviewFull: init
Date: Tue, 22 Jul 2025 15:59:48 +0000
Message-ID: <425989.c3103576222@nixpkgs.nixlore.dev>
In-Reply-To: <425989@nixpkgs.nixlore.dev>
References: <425989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425989#issuecomment-3103576222
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, maybe the name should be `nixpkgs-review-full` though.
> 
> WDYT @Mic92 ?

The Full suffix seems to be more in line with the rest of nixpkgs? Also the mix of dashes make it look a bit weird. Probably probably camelCase is a good way of telling apart normal package attributes from builders or special packages like this.
