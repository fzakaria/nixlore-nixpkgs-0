From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 26.7.1 -> 26.7.2
Date: Thu, 30 Jul 2026 18:33:26 +0000
Message-ID: <547486.c5134803981@nixpkgs.nixlore.dev>
In-Reply-To: <547486@nixpkgs.nixlore.dev>
References: <547486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547486#issuecomment-5134803981
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just security fixes, validating build right now, but it seems to work. Release is tagged, but the drafted release notes are not visible on the forge yet. I am trying to see to what extent 0.5.10 is vulnerable, but we might need to introduce the breaking changes of >26.6.0 into stable if it is.
