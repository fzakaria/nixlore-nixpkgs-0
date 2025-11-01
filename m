From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Sat, 01 Nov 2025 18:04:10 +0000
Message-ID: <451447.c3476632103@nixpkgs.nixlore.dev>
In-Reply-To: <451447@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#issuecomment-3476632103
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed itk from this PR.

getdp is broken, and has been on 10 occasions spanning about a year. So it should be marked as such. If it's fixed, it can be unmarked as broken.
