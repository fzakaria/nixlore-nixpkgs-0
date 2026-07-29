From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Wed, 29 Jul 2026 07:03:40 +0000
Message-ID: <542206.c5114292380@nixpkgs.nixlore.dev>
In-Reply-To: <542206@nixpkgs.nixlore.dev>
References: <542206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542206#issuecomment-5114292380
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am busy right now, but I would suggest that just disabling that check might the best thing to do, as it appear to be unused outside ceph itself.
