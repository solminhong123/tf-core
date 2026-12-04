resource "aws_eip" "natgw" {
  domain = "vpc"

  tags = {
    Name = "${local.namespace}-eip-natgw-${local.natgw.name}"
  }
}

# 비용 절감을 위해 NAT 게이트웨이 1개를 public-a에 둔다 (단일 AZ 의존 — 문서에 기록)
resource "aws_nat_gateway" "this" {
  allocation_id = aws_eip.natgw.id
  subnet_id     = aws_subnet.public_a.id

  tags = {
    Name = "${local.namespace}-natgw-${local.natgw.name}"
  }

  depends_on = [aws_internet_gateway.this]
}
