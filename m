From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Mon, 08 Sep 2025 19:14:47 +0000
Message-ID: <440684.c3267615000@nixpkgs.nixlore.dev>
In-Reply-To: <440684@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#issuecomment-3267615000
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! That means the issue definitely relies on the fact that `positionSeconds` needs to be casted to an `int`.
I'll inform the dev right away (who, in my opinion, answers pretty quickly).

If it takes too long (let's say more than 24 hours, what do you think?), we can then implement _temporarily_ your successful implementation until the dev fixes the issue.

Great job, everyone! :)
