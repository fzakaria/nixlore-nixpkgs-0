From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Fri, 29 May 2026 11:40:27 +0000
Message-ID: <525200.c4574501284@nixpkgs.nixlore.dev>
In-Reply-To: <525200@nixpkgs.nixlore.dev>
References: <525200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525200#issuecomment-4574501284
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed as it breaks gnat13 on x86_64/aarch64-linux and x86_64-darwin.
