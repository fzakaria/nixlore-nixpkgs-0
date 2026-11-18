From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Fix response file escaping
Date: Wed, 18 Nov 2026 23:36:50 +0000
Message-ID: <516579.c6994853367@nixpkgs.nixlore.dev>
In-Reply-To: <516579@nixpkgs.nixlore.dev>
References: <516579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516579#issuecomment-6994853367
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@henkkuli I think this is basically good, but I had to go traverse a couple links before I got to the original reported issue of weird octal escaping with the funny locale. I think it would be good to update the comment with that.
