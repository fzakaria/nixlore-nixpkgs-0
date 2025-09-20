From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: meli
Date: Sat, 20 Sep 2025 08:55:02 +0000
Message-ID: <444564.c3314822601@nixpkgs.nixlore.dev>
In-Reply-To: <444564@nixpkgs.nixlore.dev>
References: <444564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444564#issuecomment-3314822601
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Invalid memory reference"?

Nice! I can reproduce! It looks to me like a problem with the source in meli itself. So I posted to their development mailing list (awaiting approval). Lets see what we find out.
