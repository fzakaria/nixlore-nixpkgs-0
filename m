From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: fetchSubmodules to keep tests in sync
Date: Wed, 05 Aug 2026 00:15:06 +0000
Message-ID: <549342.c5186036456@nixpkgs.nixlore.dev>
In-Reply-To: <549342@nixpkgs.nixlore.dev>
References: <549342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549342#issuecomment-5186036456
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course. If it were just another comment in the previous PR, a whole round of CI wouldn't be spinning up to double check an idea that we end up not wanting to pursue. (You may notice that the darwin CI runners are often pretty backlogged.) It also fragments the conversation across two PRs, which further complicates understanding why we got to where we did.
