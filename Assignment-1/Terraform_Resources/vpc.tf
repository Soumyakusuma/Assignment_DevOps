resource "aws_vpc" "tummoc" {
  cidr_block       = var.cidr_block
  instance_tenancy = "default"
   enable_dns_hostnames = true

  tags ={
        Name="${var.project}-${var.environment}"
    }
  
}

resource "aws_internet_gateway" "tummoc_gw" {
  vpc_id = aws_vpc.tummoc.id

  tags ={
        Name="${var.project}-${var.environment}"
    }
}

resource "aws_subnet" "private" {
  count=length(var.private_cidr)
  vpc_id     = aws_vpc.tummoc.id
  cidr_block = var.private_cidr[count.index]

  availability_zone = var.availability_zone[count.index]
  map_public_ip_on_launch = false

  tags = {
        Name="${var.project}-${var.environment}-private-${var.availability_zone[count.index]}"
    }
}

resource "aws_subnet" "public" {
  count=length(var.pub_cidr)
  vpc_id     = aws_vpc.tummoc.id
  cidr_block = var.pub_cidr[count.index]

  availability_zone = var.availability_zone[count.index]
  map_public_ip_on_launch = true

  tags = {
        Name="${var.project}-${var.environment}-public-${var.availability_zone[count.index]}"
    }

}

resource "aws_route_table" "public_table" {
  vpc_id = aws_vpc.tummoc.id

  tags = {
        Name="${var.project}-${var.environment}-public"
    }

}

resource "aws_route_table" "private_table" {
  vpc_id = aws_vpc.tummoc.id

  tags ={
        Name="${var.project}-${var.environment}-private"
    }

}

  resource "aws_eip" "tummoc_eip" {
  domain   = "vpc"
  tags = {
      Name = "${var.project}-${var.environment}"
    }
  
}

resource "aws_nat_gateway" "tummoc_nat" {
  allocation_id = aws_eip.tummoc_eip.id
  subnet_id     = aws_subnet.public[0].id

  tags ={
      Name = "${var.project}-${var.environment}"
    }
  depends_on = [aws_internet_gateway.tummoc_gw]

}

 resource "aws_route" "public_route" {
     route_table_id         = aws_route_table.public_table.id
     destination_cidr_block = "0.0.0.0/0"
     gateway_id             = aws_internet_gateway.tummoc_gw.id 
   }

 resource "aws_route" "private_route" {
     route_table_id         = aws_route_table.private_table.id
     destination_cidr_block = "0.0.0.0/0" 
     nat_gateway_id =  aws_nat_gateway.tummoc_nat.id
   }

resource "aws_route_table_association" "public" {
  count= length(var.pub_cidr)
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public_table.id
}

resource "aws_route_table_association" "private" {
  count= length(var.private_cidr)
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private_table.id
}



