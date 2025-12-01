From: "Masrepus" <Masrepus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llef: Fix version parsing on Darwin
Date: Mon, 01 Dec 2025 08:27:42 +0000
Message-ID: <466761.c3595238360@nixpkgs.nixlore.dev>
In-Reply-To: <466761@nixpkgs.nixlore.dev>
References: <466761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466761#issuecomment-3595238360
X-GitHub-Login: Masrepus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah good point. What might indeed be better is to just create a regex for it that covers both cases. I'll create an upstream PR with that in a bit when I find the time 👌🏼
