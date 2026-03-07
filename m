From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging-next] Build failure: protobufc
Date: Sat, 07 Mar 2026 15:37:52 +0000
Message-ID: <497555.c4016722677@nixpkgs.nixlore.dev>
In-Reply-To: <497555@nixpkgs.nixlore.dev>
References: <497555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497555#issuecomment-4016722677
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by the bump to protobuf_34 and fixed by https://github.com/NixOS/nixpkgs/pull/497358
