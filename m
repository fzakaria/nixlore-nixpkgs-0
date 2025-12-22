From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar-bookshelf1: move to live src on sourceforge
Date: Mon, 22 Dec 2025 09:52:45 +0000
Message-ID: <473054.c3681296484@nixpkgs.nixlore.dev>
In-Reply-To: <473054@nixpkgs.nixlore.dev>
References: <473054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473054#issuecomment-3681296484
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
trying https://downloads.sourceforge.net/project/polar-bookshelf.mirror/v1.100.14/polar-desktop-app-1.100.14-amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/pkvpy32vagymrhnyzhxm7rcdf8mi0iar-nss-3.112.2-dev' from 'https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store'...
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
copying path '/nix/store/a980m1fxdzbgliv9jbck638mg9pjz2mk-python3-3.13.9-env' from 'https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store'...
copying path '/nix/store/qrhfjdpb10snd6zpbijr902jfxl6m5hk-auto-patchelf-0-unstable-2024-08-14' from 'https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store'...
copying path '/nix/store/2lcaqq9rs6mn2jlrcfk885pg72scnjcv-auto-patchelf-hook' from 'https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store'...
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download polar-desktop-app-1.100.14-amd64.deb from any mirror
```

How did you test them???
