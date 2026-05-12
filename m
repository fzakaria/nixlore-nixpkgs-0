From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] valkey: skip flaky test
Date: Tue, 12 May 2026 10:34:01 +0000
Message-ID: <519263.c4429626438@nixpkgs.nixlore.dev>
In-Reply-To: <519263@nixpkgs.nixlore.dev>
References: <519263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519263#issuecomment-4429626438
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get it, [build logs](https://github.com/Prince213/nixpkgs-review-gha/actions/runs/25727329793/job/75543369725) show nothing during `checkPhase`.

On the other hand, [OfBorg build](https://logs.ofborg.org/?key=nixos/nixpkgs.519263&attempt_id=a054428c-b5fc-43e1-99be-72851f2d28de) seems fine.
