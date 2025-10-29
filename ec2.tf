# -----------------------------
# Provider Configuration
# -----------------------------

# -----------------------------
# EC2 Instance
# -----------------------------
resource "aws_instance" "my_ec2" {
  ami           = "ami-07860a2d7eb515d9a"   # 🔁 Latest Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"                # 🔁 Apni requirement ke hisaab se badlo
  subnet_id     = "subnet-0c36e6bdcd74b3ac8"  # 🔁 Apna existing Subnet ID yaha daalo
  vpc_security_group_ids = ["sg-0229229b3d4652114"]  # 🔁 Existing Security Group ID yaha daalo
  key_name      = "Instances"              # 🔁 Apna key pair name yaha likho (AWS me jo bana hai)

  tags = {
    Name = "my-existing-vpc-ec2"            # 🔁 Instance name yaha change kar sakte ho
  }
}