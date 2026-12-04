#
# public 서브넷 (ALB · NAT 게이트웨이)
#
resource "aws_subnet" "public_a" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = local.subnet["public-a"].cidr_block
  availability_zone       = local.subnet["public-a"].availability_zone
  map_public_ip_on_launch = local.subnet["public-a"].map_public_ip_on_launch

  tags = {
    Name = "${local.namespace}-subnet-public-a"
  }
}

resource "aws_subnet" "public_c" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = local.subnet["public-c"].cidr_block
  availability_zone       = local.subnet["public-c"].availability_zone
  map_public_ip_on_launch = local.subnet["public-c"].map_public_ip_on_launch

  tags = {
    Name = "${local.namespace}-subnet-public-c"
  }
}

#
# private 서브넷 (WAS · ASG)
#
resource "aws_subnet" "private_a" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = local.subnet["private-a"].cidr_block
  availability_zone       = local.subnet["private-a"].availability_zone
  map_public_ip_on_launch = local.subnet["private-a"].map_public_ip_on_launch

  tags = {
    Name = "${local.namespace}-subnet-private-a"
  }
}

resource "aws_subnet" "private_c" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = local.subnet["private-c"].cidr_block
  availability_zone       = local.subnet["private-c"].availability_zone
  map_public_ip_on_launch = local.subnet["private-c"].map_public_ip_on_launch

  tags = {
    Name = "${local.namespace}-subnet-private-c"
  }
}

#
# 라우팅 테이블: public → 인터넷 게이트웨이
#
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }

  tags = {
    Name = "${local.namespace}-rtb-public"
  }
}

resource "aws_route_table_association" "public_a" {
  subnet_id      = aws_subnet.public_a.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_c" {
  subnet_id      = aws_subnet.public_c.id
  route_table_id = aws_route_table.public.id
}

#
# 라우팅 테이블: private → NAT 게이트웨이 (패키지 · 소스 다운로드, SSM 통신용)
#
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.this.id
  }

  tags = {
    Name = "${local.namespace}-rtb-private"
  }
}

resource "aws_route_table_association" "private_a" {
  subnet_id      = aws_subnet.private_a.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "private_c" {
  subnet_id      = aws_subnet.private_c.id
  route_table_id = aws_route_table.private.id
}
