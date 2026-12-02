output "instance_id"         { value = aws_instance.vm.id }
output "instance_private_ip" { value = aws_instance.vm.private_ip }
output "vm_name"             { value = local.vm_name }
