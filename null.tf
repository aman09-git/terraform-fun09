# resource "null_resource" "cluster" {
#   count = var.environment == "prod" ? 3 : 1
#   provisioner "file" {
#     source      = "user-data.sh"
#     destination = "/tmp/user-data.sh"
#     connection {
#       type        = "ssh"
#       user        = "ubuntu"
#       private_key = file("secops-key.pem")
#       #host        = element(aws_instance.public-servers.*.public_ip, count.index)
#       host = element(aws_instance.public-server.*.public_ip, count.index)
#     }
#   }
# }



resource "null_resource" "cluster" {
  count = var.environment == "prod" ? 3 : 1

  triggers = {
    instance_id = element(aws_instance.public-server.*.id, count.index)
  }

  provisioner "file" {
    source      = "user-data.sh"
    destination = "/tmp/user-data.sh"
    connection {
      type        = "ssh"
      user        = "ubuntu"
      private_key = file("secops-key.pem")
      host        = element(aws_instance.public-server.*.public_ip, count.index)
    }
  }
}
