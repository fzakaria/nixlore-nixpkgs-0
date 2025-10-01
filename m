From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Wed, 01 Oct 2025 19:29:53 +0000
Message-ID: <446683.c3357841264@nixpkgs.nixlore.dev>
In-Reply-To: <446683@nixpkgs.nixlore.dev>
References: <446683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446683#issuecomment-3357841264
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is fixed upstream in version 304. We'll just have to [update](https://github.com/NixOS/nixpkgs/pull/447810) and backport.

I have a local branch with cherry-picks ready to go when 304 gets merged in master.
