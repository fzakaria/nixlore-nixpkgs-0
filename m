From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman: 2026.01.19.00 -> 2026.07.27.00
Date: Wed, 12 Aug 2026 17:48:18 +0000
Message-ID: <547897.c5270424925@nixpkgs.nixlore.dev>
In-Reply-To: <547897@nixpkgs.nixlore.dev>
References: <547897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547897#issuecomment-5270424925
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On an aarch64-darwin (with nixpkgs master + this PR) I tried to build `folly fizz mvfst wangle fbthrift fb303 edencommon watchman` and only `watchman` failed.
