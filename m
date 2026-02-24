From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: fix cygwin build
Date: Tue, 24 Feb 2026 02:30:11 +0000
Message-ID: <476288.c3948531062@nixpkgs.nixlore.dev>
In-Reply-To: <476288@nixpkgs.nixlore.dev>
References: <476288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476288#issuecomment-3948531062
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gettext has been updated, so the gnulib hacks are no longer needed.  PR to remove them:  #493522
