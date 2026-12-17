#outputs for count
# # output "ec2_public_ip" {
# #   value = aws_instance.my_ec2_instance[*].public_ip
# # }
# # output "ec2_public_dns" {
# #   value = aws_instance.my_ec2_instance[*].public_dns
# # }
# # output "ec2_private_ip" {
# #   value = aws_instance.my_ec2_instance[*].private_ip
# # }
# # output "ec2_public_dns2" {
# #   value = aws_instance.my_ec2_instance2[*].public_dns
# # }
# # output "ec2_public_ip2" {
# #   value = aws_instance.my_ec2_instance2[*].public_ip
# # } 

# outputs for_each
 output "ec2_public_ip" {
  value = [for instance in aws_instance.my_ec2_instance2 : instance.public_ip]
 }
 output "ec2_public_dns2" {
   value = [for instance in aws_instance.my_ec2_instance2 : instance.public_dns]
 }