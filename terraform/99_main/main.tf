# stateファイルをS3に保存するモジュールを呼び出す
module "state_s3" {
  source        = "./modules/state_s3"  # モジュールのパス
  identifier    = local.identifier
  resource_name = local.resource_name_for_state
}
