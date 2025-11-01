From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Sat, 01 Nov 2025 18:25:49 +0000
Message-ID: <455919.r3407627761@nixpkgs.nixlore.dev>
In-Reply-To: <455919@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#pullrequestreview-3407627761
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please decouple the changes to these commits (also adding a few changes here):

```
surge-XT: no with lib; in meta
surge-XT: add mrtnvgr to maintainers
surge-XT: use finalAttrs pattern
surge-XT: fix build with cmake >= 4
surge-XT: add build options
```
