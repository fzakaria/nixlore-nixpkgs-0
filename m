From: "mfortner" <mfortner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.authelia: assertion triggers when authelia instance is disabled
Date: Sun, 26 Jul 2026 10:52:45 +0000
Message-ID: <539408.c5083157605@nixpkgs.nixlore.dev>
In-Reply-To: <539408@nixpkgs.nixlore.dev>
References: <539408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539408#issuecomment-5083157605
X-GitHub-Login: mfortner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@mfortner](https://github.com/mfortner) If you put the `@...` inside code blocks, maintainers are not notified (which is why I did not see this before I searched for authelia issues manually).
> 
> Indeed, the assertions are checked for all instances instead of only the enabled ones. I'll fix this

Thanks for explaining that, and for the fix!
