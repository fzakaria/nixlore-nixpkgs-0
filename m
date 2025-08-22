From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Fri, 22 Aug 2025 07:01:24 +0000
Message-ID: <435345.c3213281354@nixpkgs.nixlore.dev>
In-Reply-To: <435345@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#issuecomment-3213281354
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll have a go at implementing distpack again and then I'll rebase this on top of it so we can see what it looks like with a post 1.21 distpack build and a pre 1.21 non-distpack build for the source bootstrap. Will work on this in https://github.com/NixOS/nixpkgs/pull/435817.

Switching this back to a draft.
