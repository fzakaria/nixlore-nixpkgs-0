From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] formats.yaml_1_1: use remarshal v2
Date: Thu, 30 Jul 2026 16:46:52 +0000
Message-ID: <547212.c5133732769@nixpkgs.nixlore.dev>
In-Reply-To: <547212@nixpkgs.nixlore.dev>
References: <547212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547212#issuecomment-5133732769
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How sure are we that all programs and libraries can parse that? 😅

While I didn't run the NixOS tests for every module that uses `formats.yaml`, I ran quite a few for software written in different languages.
