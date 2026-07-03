From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.platforms: move primary systems to the beginning of the list
Date: Fri, 03 Jul 2026 23:12:11 +0000
Message-ID: <538262.c4879790262@nixpkgs.nixlore.dev>
In-Reply-To: <538262@nixpkgs.nixlore.dev>
References: <538262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538262#issuecomment-4879790262
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the rebuilds that aren't the typical 6 seem to be from packages that have `platforms` leaking outside of meta.
https://github.com/user-attachments/assets/64661114-a994-4c3d-b73c-70086e8bd79c
