From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_21: 21.1.0-rc3 -> 21.1.0
Date: Mon, 01 Sep 2025 19:59:21 +0000
Message-ID: <437137.c3243179780@nixpkgs.nixlore.dev>
In-Reply-To: <437137@nixpkgs.nixlore.dev>
References: <437137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437137#issuecomment-3243179780
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Aug 21 00:05:41 ofborg-core01 rabbitmq-server[2621382]: 2025-08-21 00:05:41.437137+00:00 [info] <0.240706.0> connection 208.83.1.175:55915 -> 138.199.148.47:5671: user 'nixos-foundation-macstadium-44911362' authenticated and granted access>
Aug 26 14:51:59 ofborg-core01 evaluation-filter[2621534]: 2025-08-26T14:51:59.045007Z  INFO ofborg::tasks::evaluationfilter: Found NixOS/nixpkgs#437137 to be interesting because of Opened
Aug 26 14:55:47 ofborg-core01 github-comment-poster[2621536]: 2025-08-26T14:55:47.173743Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.passthru.tests on x86_64-darwin https://logs.ofborg.org>
Aug 26 14:55:47 ofborg-core01 github-comment-poster[2621536]: 2025-08-26T14:55:47.761676Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.passthru.tests on x86_64-linux https://logs.ofborg.org/>
Aug 26 14:55:48 ofborg-core01 github-comment-poster[2621536]: 2025-08-26T14:55:48.205213Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.passthru.tests on aarch64-darwin https://logs.ofborg.or>
Aug 26 14:55:48 ofborg-core01 github-comment-poster[2621536]: 2025-08-26T14:55:48.521350Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.passthru.tests on aarch64-linux https://logs.ofborg.org>
Aug 26 15:01:13 ofborg-core01 evaluation-filter[2621534]: 2025-08-26T15:01:13.161067Z  INFO ofborg::tasks::evaluationfilter: Found NixOS/nixpkgs#437137 to be interesting because of Synchronize
Aug 26 15:03:58 ofborg-core01 github-comment-poster[2621536]: 2025-08-26T15:03:58.717030Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.passthru.tests, pkgs/development/haskell-modules/config>
Aug 26 15:03:59 ofborg-core01 github-comment-poster[2621536]: 2025-08-26T15:03:59.267926Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.passthru.tests, pkgs/development/haskell-modules/config>
Aug 26 15:03:59 ofborg-core01 github-comment-poster[2621536]: 2025-08-26T15:03:59.671921Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.passthru.tests, pkgs/development/haskell-modules/config>
Aug 26 15:04:00 ofborg-core01 github-comment-poster[2621536]: 2025-08-26T15:04:00.025010Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.passthru.tests, pkgs/development/haskell-modules/config>
Aug 26 15:06:40 ofborg-core01 evaluation-filter[2621534]: 2025-08-26T15:06:40.893424Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 26 15:06:41 ofborg-core01 evaluation-filter[2621534]: 2025-08-26T15:06:41.276936Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 26 15:06:43 ofborg-core01 evaluation-filter[2621534]: 2025-08-26T15:06:43.621108Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 26 15:06:43 ofborg-core01 evaluation-filter[2621534]: 2025-08-26T15:06:43.755411Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 26 16:47:32 ofborg-core01 github-comment-poster[2621536]: 2025-08-26T16:47:32.466577Z  INFO ofborg::tasks::githubcommentposter: check Some(Completed) llvmPackages_21, llvmPackages_21.passthru.tests on x86_64-linux https://logs.ofborg.o>
Aug 26 16:49:36 ofborg-core01 github-comment-poster[2621536]: 2025-08-26T16:49:36.223203Z  INFO ofborg::tasks::githubcommentposter: check Some(Completed) llvmPackages_21, llvmPackages_21.passthru.tests, pkgs/development/haskell-modules/con>
Aug 26 17:38:56 ofborg-core01 github-comment-poster[2621536]: 2025-08-26T17:38:56.537541Z  INFO ofborg::tasks::githubcommentposter: check Some(Completed) llvmPackages_21, llvmPackages_21.passthru.tests, pkgs/development/haskell-modules/con>
Aug 26 19:50:25 ofborg-core01 github-comment-poster[2621536]: 2025-08-26T19:50:25.419833Z  INFO ofborg::tasks::githubcommentposter: check Some(Completed) llvmPackages_21, llvmPackages_21.passthru.tests on aarch64-linux https://logs.ofborg.>
Aug 27 02:39:55 ofborg-core01 evaluation-filter[2621534]: 2025-08-27T02:39:55.437142Z  INFO ofborg::tasks::evaluationfilter: Found NixOS/nixpkgs#437137 to be interesting because of Synchronize
Aug 27 02:43:09 ofborg-core01 github-comment-poster[2621536]: 2025-08-27T02:43:09.910500Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.libc, llvmPackages_21.libc.passthru.tests, llvmPackages>
Aug 27 02:43:10 ofborg-core01 github-comment-poster[2621536]: 2025-08-27T02:43:10.301350Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.libc, llvmPackages_21.libc.passthru.tests, llvmPackages>
Aug 27 02:43:10 ofborg-core01 github-comment-poster[2621536]: 2025-08-27T02:43:10.607538Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.libc, llvmPackages_21.libc.passthru.tests, llvmPackages>
Aug 27 02:43:10 ofborg-core01 github-comment-poster[2621536]: 2025-08-27T02:43:10.953378Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.libc, llvmPackages_21.libc.passthru.tests, llvmPackages>
Aug 27 02:44:37 ofborg-core01 evaluation-filter[2621534]: 2025-08-27T02:44:37.152613Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 27 06:44:53 ofborg-core01 github-comment-poster[2621536]: 2025-08-27T06:44:53.786207Z  INFO ofborg::tasks::githubcommentposter: check Some(Completed) llvmPackages_21, llvmPackages_21.libc, llvmPackages_21.libc.passthru.tests, llvmPacka>
Aug 27 07:42:20 ofborg-core01 github-comment-poster[2621536]: 2025-08-27T07:42:20.228994Z  INFO ofborg::tasks::githubcommentposter: check Some(Completed) llvmPackages_21, llvmPackages_21.libc, llvmPackages_21.libc.passthru.tests, llvmPacka>
Aug 27 19:14:55 ofborg-core01 evaluation-filter[2621534]: 2025-08-27T19:14:55.772212Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 28 20:45:00 ofborg-core01 evaluation-filter[2621534]: 2025-08-28T20:45:00.671437Z  INFO ofborg::tasks::evaluationfilter: Found NixOS/nixpkgs#437137 to be interesting because of Synchronize
Aug 28 20:51:51 ofborg-core01 evaluation-filter[2621534]: 2025-08-28T20:51:51.798180Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 28 20:56:57 ofborg-core01 evaluation-filter[2621534]: 2025-08-28T20:56:57.259084Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 28 20:58:13 ofborg-core01 evaluation-filter[2621534]: 2025-08-28T20:58:13.849957Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 28 20:58:15 ofborg-core01 evaluation-filter[2621534]: 2025-08-28T20:58:15.132688Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 28 20:58:16 ofborg-core01 evaluation-filter[2621534]: 2025-08-28T20:58:16.219650Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 28 20:58:17 ofborg-core01 evaluation-filter[2621534]: 2025-08-28T20:58:17.129903Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 28 20:58:18 ofborg-core01 evaluation-filter[2621534]: 2025-08-28T20:58:18.407237Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 28 20:58:19 ofborg-core01 evaluation-filter[2621534]: 2025-08-28T20:58:19.295589Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 28 20:58:20 ofborg-core01 evaluation-filter[2621534]: 2025-08-28T20:58:20.058253Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 28 20:58:21 ofborg-core01 evaluation-filter[2621534]: 2025-08-28T20:58:21.152903Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 28 21:01:16 ofborg-core01 evaluation-filter[2621534]: 2025-08-28T21:01:16.667963Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 28 21:13:41 ofborg-core01 evaluation-filter[2621534]: 2025-08-28T21:13:41.578414Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Aug 31 06:59:39 ofborg-core01 github-comment-poster[3326225]: 2025-08-31T06:59:39.702704Z  INFO ofborg::tasks::githubcommentposter: check Some(Completed) llvmPackages_21, llvmPackages_21.passthru.tests on aarch64-darwin https://logs.ofborg>
Sep 01 02:06:16 ofborg-core01 github-comment-filter[3326224]: 2025-09-01T02:06:16.408848Z  INFO ofborg::tasks::githubcommentfilter: Got job: IssueComment { action: Created, comment: Comment { body: "@ofborg eval", user: User { login: "Ross>
Sep 01 02:06:35 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:06:35.984334Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Sep 01 02:08:46 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:08:46.685410Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Sep 01 18:55:23 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T18:55:23.164476Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Sep 01 19:09:20 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T19:09:20.377811Z  INFO ofborg::tasks::evaluationfilter: Found NixOS/nixpkgs#437137 to be interesting because of Synchronize
Sep 01 19:11:56 ofborg-core01 github-comment-poster[3326225]: 2025-09-01T19:11:56.775431Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.libc, llvmPackages_21.libc.passthru.tests, llvmPackages>
Sep 01 19:11:57 ofborg-core01 github-comment-poster[3326225]: 2025-09-01T19:11:57.336053Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.libc, llvmPackages_21.libc.passthru.tests, llvmPackages>
Sep 01 19:11:57 ofborg-core01 github-comment-poster[3326225]: 2025-09-01T19:11:57.654030Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.libc, llvmPackages_21.libc.passthru.tests, llvmPackages>
Sep 01 19:11:57 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T19:11:57.700860Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Sep 01 19:11:58 ofborg-core01 github-comment-poster[3326225]: 2025-09-01T19:11:58.001109Z  INFO ofborg::tasks::githubcommentposter: check Some(Queued) llvmPackages_21, llvmPackages_21.libc, llvmPackages_21.libc.passthru.tests, llvmPackages>
Sep 01 19:13:33 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T19:13:33.199946Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Sep 01 19:14:09 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T19:14:09.659733Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
