From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Thu, 29 Jan 2026 23:35:21 +0000
Message-ID: <483584.c3820937209@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3820937209
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming that does fix it, I think it's:

https://github.com/swiftlang/swift/pull/76933

I'll make a PR with this cherry-picked...
