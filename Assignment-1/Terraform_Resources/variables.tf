variable "ami_id" {
  default =  "ami-xxxxxx"
}


variable "instance" {
  default = "t3.micro"
}

variable "sg_allow"{
    default= "allow_all_ips"

}

variable "from_port"{
    default= 0
}
variable "to_port"{
    default= 0
}


variable "sg-tags" {
  default =  {
    name= "allow ssh, http and https"
}
}

variable "environment"{
    default = "Dev"

}

variable "project"{
   default = "tummoc"
}

variable "cidr_block"{
    default="10.0.0.0/16"
}


variable "pub_cidr" {
    default = ["10.0.1.0/24", "10.0.2.0/24"]
  
}

variable "private_cidr" {
    default = ["10.0.11.0/24", "10.0.12.0/24"]
  
}


variable "availability_zone" {
    default = ["us-east-1a", "us-east-1b"]
}







