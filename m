From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: broken after staging-next 2025-11-02 merge
Date: Sat, 15 Nov 2025 15:01:05 +0000
Message-ID: <461890.c3536565248@nixpkgs.nixlore.dev>
In-Reply-To: <461890@nixpkgs.nixlore.dev>
References: <461890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461890#issuecomment-3536565248
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same thing, and it impacts any other package that uses wine (i.e. yabridge). Thanks for investigating, that was on my list for today :)

Has this merge made it into unstable? I'm seeing this problem also on the latest unstable branch.
