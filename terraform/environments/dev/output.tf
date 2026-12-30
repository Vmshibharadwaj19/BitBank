output "instance_id" {
  value = module.compute.instance_id
}

output "public_ip" {
  value = module.compute.public_ip
}

output "public_dns" {
  value = module.compute.public_dns
}

output "rds_endpoint" {
  value = module.database.rds_endpoint
}
output "db_secret_arn" {
  value = module.database.db_secret_arn
}