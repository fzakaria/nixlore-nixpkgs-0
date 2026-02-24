From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextpnr, trellis: update to fix Boost 1.87+ compatibility
Date: Tue, 24 Feb 2026 23:45:10 +0000
Message-ID: <493397.r3851089313@nixpkgs.nixlore.dev>
In-Reply-To: <493397@nixpkgs.nixlore.dev>
References: <493397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493397#pullrequestreview-3851089313
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM, but please split the PR into three commits.
Ideally, all following the convention:
```
<package>: <old-version> -> <new-version>

Diff: <link-to-diff>
Changelog: <link-to-releaset-notes> (if applicable)
```
Thanks.
