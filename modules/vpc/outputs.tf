output "vpc_id" {
  value = aws_vpc.vpc.id
}

output "default_subnet_id" {
  value = aws_subnet.public.id
}