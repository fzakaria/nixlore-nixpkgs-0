From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eq10q: fix build with cmake4
Date: Tue, 21 Oct 2025 12:04:53 +0000
Message-ID: <454181.c3426259299@nixpkgs.nixlore.dev>
In-Reply-To: <454181@nixpkgs.nixlore.dev>
References: <454181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454181#issuecomment-3426259299
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon The output of this one looks right? It was failing build due to /var/empty/local/lib': No such file or directory, so I made some changes. I'm not familiar with this package/package kind so please give me your feedback.
