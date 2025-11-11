locals {
  pipe_name = var.pipe_name

  common_tags = merge(
    {
      Name = var.pipe_name
    },
    var.tags
  )
}

