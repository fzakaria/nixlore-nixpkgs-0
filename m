From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add X-Real-Port to recommended proxy config
Date: Thu, 13 Aug 2026 09:59:14 +0000
Message-ID: <512309.c5278824843@nixpkgs.nixlore.dev>
In-Reply-To: <512309@nixpkgs.nixlore.dev>
References: <512309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512309#issuecomment-5278824843
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually no, X-Real-Port is not so widespread, X-Real-Addr I've seen more often though. 

X-Forwarded-For also doesn't include the port...
