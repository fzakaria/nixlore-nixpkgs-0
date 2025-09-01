From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mat2: fix broken test
Date: Mon, 01 Sep 2025 21:43:21 +0000
Message-ID: <439328.c3243292017@nixpkgs.nixlore.dev>
In-Reply-To: <439328@nixpkgs.nixlore.dev>
References: <439328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439328#issuecomment-3243292017
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems that python312Packages.mat2 broke

@jvoisin I can confirm that https://github.com/jvoisin/mat2/commit/f07344444d6d2f04a1f93e2954f4910b194bee0c breaks the test on Python 3.12.
