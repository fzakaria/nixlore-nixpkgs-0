From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deepin desktop: installation fails
Date: Thu, 06 Nov 2025 20:00:08 +0000
Message-ID: <459244.c3499178442@nixpkgs.nixlore.dev>
In-Reply-To: <459244@nixpkgs.nixlore.dev>
References: <459244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459244#issuecomment-3499178442
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I imagine this is a regression introduced by some series of backports over the last few months. Deepin is no longer maintained in Nixpkgs (see: https://github.com/NixOS/nixpkgs/issues/422090), so it's unlikely to get a fix for this issue. I'd highly recommend that you migrate to a different DE setup as soon as possible.
