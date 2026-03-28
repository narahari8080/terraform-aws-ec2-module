variable "ami_id" {
    type = string
    #default = "ami-0c55b159cbfafe1f0"
}

variable "instance_type" {
    default = "t2.small"
    type = string
    validation {
        condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
        error_message = "Instance type can only be one of t3.micro, t3.small, t3.medium"
    }
}

variable "sg_id" {
    type = list(string)
}