From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Thu, 29 Jan 2026 18:12:26 +0000
Message-ID: <483584.c3819369502@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3819369502
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and yet I can reproduce the failure.

The only success I've seen has been with sandboxing, so that's consistent.

That being said, I've seen some strange inconsistencies in dev shell, and I'm 90% sure I had a failure with sandboxing on this machine, so I'm leaning toward it being intermittent.
