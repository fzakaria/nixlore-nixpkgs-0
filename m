From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildPython*`: Document arguments unable to reference directly from `finalAttrs`
Date: Mon, 05 Jan 2026 03:03:42 +0000
Message-ID: <477007.c3708780748@nixpkgs.nixlore.dev>
In-Reply-To: <477007@nixpkgs.nixlore.dev>
References: <477007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477007#issuecomment-3708780748
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient In addition, do you think it is a good idea to `inherit format` from the main package in `fetchPypi`?
