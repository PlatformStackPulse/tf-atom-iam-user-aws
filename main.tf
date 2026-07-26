# -----------------------------------------------------------------------------
# tf-atom-iam-user-aws
#
# Single-resource atom: one aws_iam_user, gated by the standard `enabled`
# flag from context.tf.
# -----------------------------------------------------------------------------

resource "aws_iam_user" "this" {
  count = local.enabled ? 1 : 0

  name                 = coalesce(var.user_name, module.this.id)
  path                 = var.path
  permissions_boundary = var.permissions_boundary
  force_destroy        = var.force_destroy
  tags                 = local.tags
}
