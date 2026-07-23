From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfixtools: pcre -> pcre2
Date: Thu, 23 Jul 2026 15:53:44 +0000
Message-ID: <532824.c5060517441@nixpkgs.nixlore.dev>
In-Reply-To: <532824@nixpkgs.nixlore.dev>
References: <532824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532824#issuecomment-5060517441
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at upstream having last made a change a decade ago, why not migrate to postsrsd, if what you want is Sender Rewriting Scheme support?

Then we could drop this dead package.
