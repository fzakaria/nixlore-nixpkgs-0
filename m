From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Thu, 12 Feb 2026 12:42:40 +0000
Message-ID: <464258.c3890735966@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-3890735966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/yfjfnsbapxan9p5d19z86n7kzrcbvq61-rollo-cups-driver-1.8.4.tar.gz.drv'...
rollo-cups-driver> structuredAttrs is enabled
copying path '/nix/store/rcp235j37hm37z95gbycan2l1afp2fbg-cups-2.4.16-lib' from 'https://cache.nixos.org/'...
copying path '/nix/store/47bvlqrx8yqw4fi9j4j4f599s9zc6q2w-cups-2.4.16' from 'https://cache.nixos.org/'...
rollo-cups-driver> 
rollo-cups-driver> trying https://rollo-main.b-cdn.net/driver-dl/linux/rollo-cups-driver-1.8.4.tar.gz
rollo-cups-driver>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
rollo-cups-driver>                                  Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/42bjj6vp4q6wj4gbs0v6kzjxl82v1rqk-cups-2.4.16-dev' from 'https://cache.nixos.org/'...
rollo-cups-driver>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
rollo-cups-driver> curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
rollo-cups-driver> Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
rollo-cups-driver>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
rollo-cups-driver> curl: (22) The requested URL returned error: 403
rollo-cups-driver> Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
rollo-cups-driver> Warning: left.
copying path '/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0' from 'https://cache.nixos.org/'...
copying path '/nix/store/gidygr7l2i5kckd3zv9kfjcymxcycw6y-stdenv-linux' from 'https://cache.nixos.org/'...
rollo-cups-driver>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
rollo-cups-driver> curl: (22) The requested URL returned error: 403
rollo-cups-driver> Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
rollo-cups-driver>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
rollo-cups-driver> curl: (22) The requested URL returned error: 403
rollo-cups-driver> error: cannot download rollo-cups-driver-1.8.4.tar.gz from any mirror
error: Cannot build '/nix/store/yfjfnsbapxan9p5d19z86n7kzrcbvq61-rollo-cups-driver-1.8.4.tar.gz.drv'.
```

download is down.
