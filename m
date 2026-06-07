From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: test and work around upstream bug#81105
Date: Sun, 07 Jun 2026 07:47:54 +0000
Message-ID: <528764.c4641854351@nixpkgs.nixlore.dev>
In-Reply-To: <528764@nixpkgs.nixlore.dev>
References: <528764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528764#issuecomment-4641854351
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For prospective onlookers:

```bash
INFOPATH=$INFOPATH: emacs
```

then inspect the variable `Info-directory-list`
