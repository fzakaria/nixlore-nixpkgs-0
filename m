From: "eripa" <eripa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blowfish-tools: init at 1.10.0
Date: Mon, 25 Aug 2025 20:24:35 +0000
Message-ID: <426247.c3221632845@nixpkgs.nixlore.dev>
In-Reply-To: <426247@nixpkgs.nixlore.dev>
References: <426247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426247#issuecomment-3221632845
X-GitHub-Login: eripa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we could provide `hugo` in the package too?
> 
> ```
> Welcome to Blowfish tools.
> I can help you setup a new project from scratch or configure an existing one (or both).
> Please choose one of the options below, start typing to search.
> ✔ What do you need help with? · Setup a new website with Blowfish
> ✖ Hugo is not available
> Please install Hugo and try again.
> You can download it from https://gohugo.io/getting-started/installing/
> ```

Thanks for the suggestion. I added a wrapper which includes `hugo`.
