variable "ami_id" {
  type = string
  description = "This is the AMI used for Intsnace Creation"
}

variable "instance_type" {
  type = string
  description = "Instance Type used for Instance Creation"
  validation {
    condition = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "Please select either t3 micro or small or medium"
  }
}

variable "sg_ids" {
  type = list
}

variable "tags" {
  type = map 
  default = {}
}