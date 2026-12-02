
# ==================================================
# SSH KEY PAIR
# ==================================================

resource "aws_key_pair" "ssh_key" {
  key_name = "${var.name}-ssh-key"

  public_key = file(
    "${path.module}/${var.ssh_public_key_file}"
  )

  tags = merge(local.common_tags, {
    Name = "${var.name}-ssh-key"
  })
}
