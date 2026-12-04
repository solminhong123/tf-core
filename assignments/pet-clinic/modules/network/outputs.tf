output "vpc" {
  description = "VPC (이름을 키로 한 객체)"
  value = {
    (local.vpc.name) = {
      id         = aws_vpc.this.id
      cidr_block = aws_vpc.this.cidr_block
    }
  }
}

output "subnet" {
  description = "서브넷 (이름을 키로 한 객체)"
  value = {
    "public-a" = {
      id         = aws_subnet.public_a.id
      cidr_block = aws_subnet.public_a.cidr_block
    }
    "public-c" = {
      id         = aws_subnet.public_c.id
      cidr_block = aws_subnet.public_c.cidr_block
    }
    "private-a" = {
      id         = aws_subnet.private_a.id
      cidr_block = aws_subnet.private_a.cidr_block
    }
    "private-c" = {
      id         = aws_subnet.private_c.id
      cidr_block = aws_subnet.private_c.cidr_block
    }
  }
}
