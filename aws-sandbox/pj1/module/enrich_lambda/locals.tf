locals {
    function_name = var.function_name

  common_tags = merge(
    {
      Name = var.function_name
    },
    var.tags
  )
}