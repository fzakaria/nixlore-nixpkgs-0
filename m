From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] perlPackages.YAMLSyck: 1.34 -> 1.36
Date: Tue, 30 Dec 2025 10:22:21 +0000
Message-ID: <475167.r3617829335@nixpkgs.nixlore.dev>
In-Reply-To: <475167@nixpkgs.nixlore.dev>
References: <475167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475167#pullrequestreview-3617829335
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything looks good, changelog does not a show a blocker for a backport.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475167`
Commit: `25d4a74c93028f53e540e413f753984a7f555301`

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- perl538Packages.BeanstalkClient
- perl538Packages.BeanstalkClient.devdoc
- perl538Packages.CPAN
- perl538Packages.CPAN.devdoc
- perl538Packages.GraphicsColor
- perl538Packages.GraphicsColor.devdoc
- perl538Packages.MooseXStorage
- perl538Packages.MooseXStorage.devdoc
- perl538Packages.MooseXStorageFormatJSONpm
- perl538Packages.MooseXStorageFormatJSONpm.devdoc
- perl538Packages.YAMLSyck
- perl538Packages.YAMLSyck.devdoc
- perlPackages.BeanstalkClient (perl540Packages.BeanstalkClient)
- perlPackages.BeanstalkClient.devdoc (perl540Packages.BeanstalkClient.devdoc)
- perlPackages.CPAN (perl540Packages.CPAN)
- perlPackages.CPAN.devdoc (perl540Packages.CPAN.devdoc)
- perlPackages.GraphicsColor (perl540Packages.GraphicsColor)
- perlPackages.GraphicsColor.devdoc (perl540Packages.GraphicsColor.devdoc)
- perlPackages.MooseXStorage (perl540Packages.MooseXStorage)
- perlPackages.MooseXStorage.devdoc (perl540Packages.MooseXStorage.devdoc)
- perlPackages.MooseXStorageFormatJSONpm (perl540Packages.MooseXStorageFormatJSONpm)
- perlPackages.MooseXStorageFormatJSONpm.devdoc (perl540Packages.MooseXStorageFormatJSONpm.devdoc)
- perlPackages.YAMLSyck (perl540Packages.YAMLSyck)
- perlPackages.YAMLSyck.devdoc (perl540Packages.YAMLSyck.devdoc)
- shelldap

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
