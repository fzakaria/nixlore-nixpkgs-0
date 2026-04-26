From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: ship upstream tmpfiles.d configuration
Date: Sun, 26 Apr 2026 18:14:46 +0000
Message-ID: <513741.c4322676874@nixpkgs.nixlore.dev>
In-Reply-To: <513741@nixpkgs.nixlore.dev>
References: <513741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513741#issuecomment-4322676874
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't build for me.
```
wrapping `/nix/store/61gvxnd3c14vm2wvf48xd7dfkda2d8hl-ceph-20.2.1/bin/crushdiff'...
Rewriting #!/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash to #!/nix/store/jczbi6lb8vws7zc251v47bpijh805lyg-python3-3.12.13
Rewriting #!/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash to #!/nix/store/jczbi6lb8vws7zc251v47bpijh805lyg-python3-3.12.13
Rewriting #!/nix/store/imgdaxz9bs03mg8sy9jqifgbhbsr1l30-python3-3.12.13-env/bin/python3.12 to #!/nix/store/jczbi6lb8vws7zc251v47bpijh805lyg-python3-3.12.13
wrapping `/nix/store/61gvxnd3c14vm2wvf48xd7dfkda2d8hl-ceph-20.2.1/bin/cephfs-top'...
Rewriting #!/nix/store/28gh3qmd0c8bh2dnsrb33yhmfdcp6r4f-gawk-5.4.0/bin/awk -f to #!/nix/store/jczbi6lb8vws7zc251v47bpijh805lyg-python3-3.12.13
Rewriting #!/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/sh to #!/nix/store/jczbi6lb8vws7zc251v47bpijh805lyg-python3-3.12.13
Rewriting #!/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash to #!/nix/store/jczbi6lb8vws7zc251v47bpijh805lyg-python3-3.12.13
Rewriting #!/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/sh to #!/nix/store/jczbi6lb8vws7zc251v47bpijh805lyg-python3-3.12.13
install: cannot stat 'systemd/ceph.tmpfiles.d': No such file or directory
```
