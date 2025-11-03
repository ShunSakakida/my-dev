locals {
  table_name = var.table_name

  common_tags = merge(
    {
      Name = var.table_name
    },
    var.tags
  )
}

