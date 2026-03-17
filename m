From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin: inherit arguments from texlive
Date: Tue, 17 Mar 2026 08:37:43 +0000
Message-ID: <499903.c4073245891@nixpkgs.nixlore.dev>
In-Reply-To: <499903@nixpkgs.nixlore.dev>
References: <499903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499903#issuecomment-4073245891
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

newScope over args would _only_ avoid the list duplication, but as you prefer
