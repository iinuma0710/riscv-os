# RISC-V OS 自作
自作 RISC-V CPU の上で動かすことを目標に、OS の実装を進めていきます。

## 参考書・参考 Web サイト
- 怒田晟也 (2023)『[自作 OS で学ぶマイクロカーネルの設計と実装](https://www.shuwasystem.co.jp/book/9784798068718.html)』秀和システム
  - C 言語で RV32 に対応した HinaOS を実装する書籍
  - GitHub: [https://github.com/nuta/microkernel-book](https://github.com/nuta/microkernel-book)
- hikalium (2025)『[[作って学ぶ] OS のしくみ I](https://gihyo.jp/book/2025/978-4-297-14859-1)』 技術評論社
  - Rust で x86_64 アーキテクチャに対応した WasabiOS を実装する書籍
  - GitHub: [https://github.com/hikalium/wasabi](https://github.com/hikalium/wasabi)
- 木村優之 (2022)『[作って学ぶコンピュータアーキテクチャ LLVM と RISC-V による低レイヤプログラミングの基礎](https://gihyo.jp/book/2022/978-4-297-12914-9)』 技術評論社
  - LLVM のバックエンドを実装しながら ISA や定例やプログラミングの仕組みを学ぶ書籍
  - GitHub: [https://github.com/msyksphinz-self/support_ca_llvm_book](https://github.com/msyksphinz-self/support_ca_llvm_book)
- Russ Cox, Frans Kaashoek, Robert Morris (2026)『[xv6: a simple, Unix-like teaching operating system](https://mit-pdos.github.io/xv6-riscv-book/book.pdf)』MIT
  - UNIX 互換の RISC-V 向けの OS を実装する MIT の教材
  - GitHub: [https://github.com/mit-pdos/xv6-riscv-book](https://github.com/mit-pdos/xv6-riscv-book)


## 環境構築
WSL2 上の Ubuntu、ネイティブの Ubuntu 上で Docker を使って開発環境を構築します。

### Docker のインストール
Docker は下記のコマンドで最新バージョンをインストールします。

```bash
$ sudo apt update
$ sudo apt install ca-certificates curl gnupg lsb-release
$ curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
$ echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
$ sudo apt update
$ sudo apt install docker-ce docker-ce-cli containerd.io docker-compose-plugin
```

管理者権限無しでも Docker を使えるようにしておきます。

```bash
$ sudo gpasswd -a yuko docker

# ソケット周りでエラーが出る場合は下記も実行
$ sudo chmod 666 /var/run/docker.sock
```

### Docker イメージのビルドとコンテナの立ち上げ
以下のコマンドでコンテナを立ち上げます。

```bash
$ docker compose build
$ docker compose up -d
```

コンテナ内で作業するときは、以下のコマンドを実行します。

```bash
$ docker compose exec riscv-os /bin/bash
```

### QEMU の GUI 接続
コンテナの 5900 番ポートを開けて VNC で GUI 接続できるようにしています。
ホスト PC 側に VNC クライアント (TigerVNC Viewer) をインストールしておきます。

```bash
$ sudo apt update && sudo apt install -y tigervnc-viewer
```

GUI への接続は以下のコマンドで行います。

```bash
$ vncviewer localhost:5900
```