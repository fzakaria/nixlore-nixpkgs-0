From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsser: init at 1.9
Date: Thu, 20 Aug 2026 16:39:58 +0000
Message-ID: <554729.c5358894733@nixpkgs.nixlore.dev>
In-Reply-To: <554729@nixpkgs.nixlore.dev>
References: <554729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554729#issuecomment-5358894733
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably needs `__darwinAllowLocalNetworking = true;`... also on related note, does this support `versionCheckHook`?
