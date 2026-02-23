#Terraform ALB variables

variable "app1_DNS_name" {
    description = "App1 DNS name"
    type = string
    default = "asg1.suryatestdomain.com"
  
}

variable "app2_DNS_name" {
    description = "App2 DNS name"
    type = string
    default = "app2.suryatestdomain.com"
  
}