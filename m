From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove aes_generic usage
Date: Sun, 29 Mar 2026 21:45:04 +0000
Message-ID: <504812.c4151150776@nixpkgs.nixlore.dev>
In-Reply-To: <504812@nixpkgs.nixlore.dev>
References: <504812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504812#issuecomment-4151150776
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that deprecating available options when they become unused is better UX than breaking, especially in cases like these where it is not particularly relevant to a user that this change is happening.
