# github-iac-management

Terraform で GitHub リポジトリを管理するための構成です。

## 前提

- Terraform 1.5 以上
- リポジトリ管理権限を持つ GitHub token
- Terraform を実行する shell に `GITHUB_TOKEN` が設定されていること

tfenv を使う場合、このリポジトリの `.terraform-version` に合わせて Terraform をインストールします。

```sh
tfenv install
```

## 使い方

サンプルをコピーし、管理対象の owner と repository を設定します。

```sh
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
```

`repositories` の各要素が `modules/github-repository` に渡されます。`name` を指定しない場合、マップのキーがリポジトリ名になります。

```hcl
repositories = {
  my-private-repository = {
    description = "Managed by Terraform."
  }
}
```

公開範囲はデフォルトで `private` です。必要なリポジトリだけ `visibility = "public"` または `visibility = "internal"` を指定します。

## 既存リポジトリの import

GitHub にすでに存在するリポジトリは、apply の前に Terraform state へ import します。

```sh
terraform import 'module.repositories["my-private-repository"].github_repository.this' my-private-repository
terraform plan
```

import 後の plan を確認し、意図しない差分がなくなるように `terraform.tfvars` を調整してください。
