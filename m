From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pikepdf: 10.16.0 -> 10.17.0
Date: Thu, 29 Oct 2026 17:41:44 +0000
Message-ID: <580280.c6504025999@nixpkgs.nixlore.dev>
In-Reply-To: <580280@nixpkgs.nixlore.dev>
References: <580280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580280#issuecomment-6504025999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot currently test due to unrelated breakages:
```
 python3.14-dnspython> 
  python3.14-dnspython> ERROR Unmet dependencies (checked against /nix/store/zggv9hxmhyaxg6lpwgkmwf8agb09dk7k-python3-3.14.10/bin/python3.14):
  python3.14-dnspython>   uv_build<0.13.0,>=0.9.21
  python3.14-dnspython>           wanted: <0.13.0,>=0.9.21
  python3.14-dnspython>           found: 0.13.4
  error: Cannot build '/nix/store/kzzbxrjv85q66khqjm63l02n6n77gljz-python3.14-dnspython-2.9.0.drv'.
```
