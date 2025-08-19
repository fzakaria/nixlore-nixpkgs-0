From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Tue, 19 Aug 2025 15:42:47 +0000
Message-ID: <434941.c3201276781@nixpkgs.nixlore.dev>
In-Reply-To: <434941@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#issuecomment-3201276781
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @emilazy.

> You don’t have to specify apple-sdk as a build input. It’s included in stdenv. 

Feedback like this is the reason I ping NixOS/darwin-core instead of NixOS/darwin-maintainers.  Do you think NixOS/darwin-maintainers can also give feedbacks like this?

In addition, I request darwin Emacs users to review and test this PR in #395169 as an alternative of pinging NixOS/darwin-maintainers.  Do you think it is the right action?
