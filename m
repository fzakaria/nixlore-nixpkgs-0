From: "freyacodes" <freyacodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_darktable_5.4.1_=E2=86=92_5.6.0?=
Date: Mon, 22 Jun 2026 16:32:16 +0000
Message-ID: <534268.c4770588048@nixpkgs.nixlore.dev>
In-Reply-To: <534268@nixpkgs.nixlore.dev>
References: <534268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534268#issuecomment-4770588048
X-GitHub-Login: freyacodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm inclined to add a package parameter with which users can opt in or out of the AI features. By default I think that we should pass no flag, which currently means no AI features.

It looks to me like the new AI features relate to masking, denoising, and upscaling. I personally think those are nice to have, as opposed to purely generative AI.
