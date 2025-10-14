From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: move eval from push to queue
Date: Tue, 14 Oct 2025 13:29:08 +0000
Message-ID: <451926.c3401868405@nixpkgs.nixlore.dev>
In-Reply-To: <451926@nixpkgs.nixlore.dev>
References: <451926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451926#issuecomment-3401868405
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunate if that's the case since the docs don't say about the [actions@someCommit](https://docs.github.com/en/actions/how-tos/write-workflows/choose-where-workflows-run/choose-the-runner-for-a-job#example-combining-groups-and-labels) either.
I was asking since I saw by looking at [tags](https://github.com/actions/runner-images/releases/tag/ubuntu24%2F20250929.60) that the contents of the ubuntu-24.04 changes, which might not be desirable.
