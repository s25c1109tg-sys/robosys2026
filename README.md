# sensor_jump コマンド

![test](https://github.com/s25c1109tg-sys/robosys2026/actions/workflows/test.yml/badge.svg)

このコマンドは、数値を1行に1つずつ、標準入力から渡し、入力されたセンサー値を前の値と比べ、変化の大きさが指定したしきい値
を超えたとき、変化があった行の番号と新しい値を表示します。
しきい値はコマンドの引数として指定し、入力やしきい値が不正な時エラーの説明は標準エラーに出ます。
急変があってもなくても正常終了でコードは０、入力やしきい値が不正なら終了コードは１になります。
距離センサの記録にも使えます。

## インストール

```sh
$ git clone https://github.com/s25c1109tg-sys/robosys2026.git
$ cd robosys2026
$ chmod +x sensor_jump
```

## 使い方

```sh
$ printf '10\n11\n12\n40\n41\n' | ./sensor_jump 10
4 40
```

## plus コマンド

plus は、標準入力から受け取った数値を足し合わせて、合計を表示するコマンドです。

```sh
$ seq 5 | ./plus
15
```

## 必要なソフトウェア

- Python 3
- テスト済みバージョン：3.10〜3.14

## テスト

`./test.bash` を実行すると、`plus` と `sensor_jump` のテストが一通り行われます。
通常の値とエラーになる値の両方を試しており、すべてのテストが成功すると `OK`と表示されます。
また、GitHubへプッシュしたときにも、GitHub Actionsで同じテストが自動で実行されます。

```sh
$ ./test.bash
```

## テスト環境

- Ubuntu 24.04 LTS
- GitHub Actions

## ライセンス

このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。

© 2026 Yuusyou Mihara

## 出典

plusは自分で作ったものではなく、講義資料を参考にしたコマンドです。
講義資料はCC BY-SA 4.0で公開されています。

- https://github.com/tarolab-cit/lectures/tree/main/robosys2026
- © 2026 Taro Suzuki
