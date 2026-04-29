From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: add patch reverting problematic commit from upstream
Date: Wed, 29 Apr 2026 20:44:46 +0000
Message-ID: <514839.c4347387462@nixpkgs.nixlore.dev>
In-Reply-To: <514839@nixpkgs.nixlore.dev>
References: <514839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514839#issuecomment-4347387462
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worry that this will be an ongoing burden to maintain in nixpkgs as groff moves forward, whereas #514498 proposes using an existing upstream patch and applies it to the 1.24.1 sources.
