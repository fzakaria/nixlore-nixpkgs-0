From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy-cli: init at version 1.68.0
Date: Wed, 04 Mar 2026 04:13:43 +0000
Message-ID: <496404.r3886577186@nixpkgs.nixlore.dev>
In-Reply-To: <496404@nixpkgs.nixlore.dev>
References: <496404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496404#pullrequestreview-3886577186
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking good, some changes I would personally do in followup pr, but I approve of this. Just squash the commits like `smithy-cli: build from source` & `smithy-cli: Use nixpkgs default versions of java and gradle` to the init commit as it makes sures it follows [our commit guidelines](https://github.com/NixOS/nixpkgs?tab=contributing-ov-file#commit-conventions) before merging. A commiter could do this for you or if you choose to learn you can do it yourself. Also I want to give a warm welcome to you for contributing.

Reviewed-by: eveeifyeve <eveeifyeve@users.noreply.github.com>
