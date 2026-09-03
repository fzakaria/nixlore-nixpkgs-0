From: "dustins" <dustins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: add extraArgs option for additional step-ca CLI flags
Date: Thu, 03 Sep 2026 13:52:03 +0000
Message-ID: <541493.c5526828814@nixpkgs.nixlore.dev>
In-Reply-To: <541493@nixpkgs.nixlore.dev>
References: <541493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541493#issuecomment-5526828814
X-GitHub-Login: dustins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @bjornfor could you add the `backport release-26.05` tag so it can be backported? I think since it is just an addition and a noop if not defined it should be a safe addition.
