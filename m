From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.clang-tools: add support for -cxx-isystem
Date: Mon, 24 Nov 2025 20:45:13 +0000
Message-ID: <462747.c3572657611@nixpkgs.nixlore.dev>
In-Reply-To: <462747@nixpkgs.nixlore.dev>
References: <462747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462747#issuecomment-3572657611
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What branch are you using? This fix won’t land in master until after the next staging cycle. If you’re using the release-25.11 branch, it won’t land until after the next staging-25.11 cycle. From what I understand, a (likely final) staging-25.05 cycle is planned next, so it may take a little bit for the backported fix to hand in 25.11.
