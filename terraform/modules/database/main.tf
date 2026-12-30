resource "aws_db_subnet_group" "bitbank" {
  name       = "bitbank-db-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "bitbank-db-subnet-group"
  }
}
resource "aws_db_instance" "bitbank"{
    identifier = "bitbank-sql"
    engine = "mysql"
    engine_version = "8.0.46"
    instance_class="db.t3.micro"
    allocated_storage = 20
    storage_type = "gp3"
    db_name = var.db_name
    username = var.db_username
    manage_master_user_password = true
    vpc_security_group_ids = [var.rds_security_group_id]
    db_subnet_group_name   = aws_db_subnet_group.bitbank.name
    publicly_accessible = false
  multi_az            = false

  storage_encrypted = true

  backup_retention_period = 1
  skip_final_snapshot     = true

  tags = {
    Name = "bitbank-mysql"
  }

}