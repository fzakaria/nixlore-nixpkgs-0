From: "Zer0-02-dev" <Zer0-02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.ente Configure virtual host for albums instead of alias
Date: Tue, 11 Aug 2026 02:07:55 +0000
Message-ID: <545460.c5248208594@nixpkgs.nixlore.dev>
In-Reply-To: <545460@nixpkgs.nixlore.dev>
References: <545460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545460#issuecomment-5248208594
X-GitHub-Login: Zer0-02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~AFAIK with this change the generated public URL to a shared photo or album (at least for me) is going to photos.mydomain.com, when it should be going to albums.mydomain.com. But manually changing the url does mean that I can now send a public link to view images without logging in!~~

Oh wait, I am mistaken. In the browser, I had the custom domain setting set to photos.mydomain.com (if you go to the menu -> preferences -> custom domains) so make sure you don't have that set to anything!
