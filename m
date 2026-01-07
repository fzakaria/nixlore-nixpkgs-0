From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Wed, 07 Jan 2026 14:42:41 +0000
Message-ID: <458502.c3719197324@nixpkgs.nixlore.dev>
In-Reply-To: <458502@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#issuecomment-3719197324
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed a new version of this pull request with the following changes:

- I got rid of the `stringItemTableAttrs` variable based on feedback from [this comment](https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2594791810).

- I rebased this branch on 36f60e183237e0501409df544e0154184ca9a069 (a newer commit from the `master` branch).
