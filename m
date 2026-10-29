From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Thu, 29 Oct 2026 11:41:43 +0000
Message-ID: <482818.rc4411868894@nixpkgs.nixlore.dev>
In-Reply-To: <482818.patch.7a9f57176d2c@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev> <482818.patch.7a9f57176d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#discussion_r4411868894
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix

```suggestion
    maintainers = with lib.maintainers; [
      markuskowa
      doronbehar
    ];
```
