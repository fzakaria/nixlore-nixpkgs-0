From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-script: 0.35.0 -> 0.36.0
Date: Sun, 17 Aug 2025 23:50:06 +0000
Message-ID: <434224.c3194735946@nixpkgs.nixlore.dev>
In-Reply-To: <434224@nixpkgs.nixlore.dev>
References: <434224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434224#issuecomment-3194735946
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested running:

```rust
#!/nix/store/dgy52i998mamalf9jzipb7bf585h1wsl-rust-script-0.36.0/bin/rust-script
fn main() {
    println!("hello")
}
```
