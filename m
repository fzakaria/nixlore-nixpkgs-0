From: "lukas-sgx" <lukas-sgx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: 3.4 -> 3.5.1
Date: Thu, 27 Aug 2026 12:50:43 +0000
Message-ID: <557033.c5439386568@nixpkgs.nixlore.dev>
In-Reply-To: <557033@nixpkgs.nixlore.dev>
References: <557033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557033#issuecomment-5439386568
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
ls -laR /nix/store/qbq69pzrp2pg9894cn0y0h07lk9fg0sl-glfw-3.5.1/                
/nix/store/qbq69pzrp2pg9894cn0y0h07lk9fg0sl-glfw-3.5.1/:
total 224
dr-xr-xr-x 3 root root     4096 Jan  1  1970 .
drwxrwxr-t 1 root nixbld 217088 Aug 27 12:48 ..
dr-xr-xr-x 2 root root     4096 Jan  1  1970 lib

/nix/store/qbq69pzrp2pg9894cn0y0h07lk9fg0sl-glfw-3.5.1/lib:
total 448
dr-xr-xr-x 2 root root   4096 Jan  1  1970 .
dr-xr-xr-x 3 root root   4096 Jan  1  1970 ..
lrwxrwxrwx 1 root root     12 Jan  1  1970 libglfw.so -> libglfw.so.3
lrwxrwxrwx 1 root root     14 Jan  1  1970 libglfw.so.3 -> libglfw.so.3.5
-r-xr-xr-x 1 root root 449296 Jan  1  1970 libglfw.so.3.5
````
