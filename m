From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potential buffer under-read in ungetwc
Date: Thu, 21 May 2026 15:23:25 +0000
Message-ID: <512406.c4509728960@nixpkgs.nixlore.dev>
In-Reply-To: <512406@nixpkgs.nixlore.dev>
References: <512406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512406#issuecomment-4509728960
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO fixed through https://sourceware.org/git/?p=glibc.git;a=commit;h=b4bca35ab9 ?
