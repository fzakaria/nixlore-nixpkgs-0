From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: journalctl spam
Date: Fri, 06 Feb 2026 00:37:35 +0000
Message-ID: <486164.c3857147007@nixpkgs.nixlore.dev>
In-Reply-To: <486164@nixpkgs.nixlore.dev>
References: <486164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486164#issuecomment-3857147007
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will play around with a few configs that might be affecting logging level. It's an electron app, so there are a few places where either it isn't defaulting to the right log level or is possibly running in "staging/testing" mode.

Let me also shoot a note to their team and see if they have any thoughts.
