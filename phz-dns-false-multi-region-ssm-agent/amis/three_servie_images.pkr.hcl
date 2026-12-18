
# ==================================
# Virginia AMI
# ==================================

source "amazon-ebs" "virginia" {
  ami_name      = "${var.owner}-virginia-fakeservice-{{timestamp}}"
  region        = var.aws_virginia_region
  instance_type = var.aws_instance_type

  tags = {
    Name    = "${var.owner}-virginia-fakeservice"
    Service = "virginia"
  }

  source_ami_filter {
    filters = {
      virtualization-type = "hvm"
      name                = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
      root-device-type    = "ebs"
    }
    owners      = ["099720109477"]
    most_recent = true
  }

  communicator = "ssh"
  ssh_username = "ubuntu"
}

build {
  sources = ["source.amazon-ebs.virginia"]

  provisioner "shell" {
    inline = [
      "sudo DEBIAN_FRONTEND=noninteractive apt-get update",
      "sudo DEBIAN_FRONTEND=noninteractive apt-get install -y docker.io",
      "sudo systemctl enable --now docker",
      "sudo docker pull nicholasjackson/fake-service:v0.23.1",
      "sudo docker run -d --name virginia-service --restart unless-stopped -p 9003:9003 -e NAME=virginia -e LISTEN_ADDR=0.0.0.0:9003 nicholasjackson/fake-service:v0.23.1",
      "sudo snap remove amazon-ssm-agent || true",
      "sudo DEBIAN_FRONTEND=noninteractive apt-get purge -y amazon-ssm-agent || true"
    ]
  }
}

# ==================================
# Ohio AMI
# ==================================

source "amazon-ebs" "ohio" {
  ami_name      = "${var.owner}-ohio-fakeservice-{{timestamp}}"
  region        = var.aws_ohio_region
  instance_type = var.aws_instance_type

  tags = {
    Name    = "${var.owner}-ohio-fakeservice"
    Service = "ohio"
  }

  source_ami_filter {
    filters = {
      virtualization-type = "hvm"
      name                = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
      root-device-type    = "ebs"
    }
    owners      = ["099720109477"]
    most_recent = true
  }

  communicator = "ssh"
  ssh_username = "ubuntu"
}

build {
  sources = ["source.amazon-ebs.ohio"]

  provisioner "shell" {
    inline = [
      "sudo DEBIAN_FRONTEND=noninteractive apt-get update",
      "sudo DEBIAN_FRONTEND=noninteractive apt-get install -y docker.io",
      "sudo systemctl enable --now docker",
      "sudo docker pull nicholasjackson/fake-service:v0.23.1",
      "sudo docker run -d --name ohio-service --restart unless-stopped -p 9004:9004 -e NAME=ohio -e LISTEN_ADDR=0.0.0.0:9004 nicholasjackson/fake-service:v0.23.1",
      "sudo snap remove amazon-ssm-agent || true",
      "sudo DEBIAN_FRONTEND=noninteractive apt-get purge -y amazon-ssm-agent || true"
    ]
  }
}

# ==================================
# Canada AMI
# ==================================

source "amazon-ebs" "canada" {
  ami_name      = "${var.owner}-canada-fakeservice-{{timestamp}}"
  region        = var.aws_canada_region
  instance_type = var.aws_instance_type
  subnet_id                   = "subnet-00342ceb70fe0f3bf"
  associate_public_ip_address = true

  tags = {
    Name    = "${var.owner}-canada-fakeservice"
    Service = "canada"
  }

  source_ami_filter {
    filters = {
      virtualization-type = "hvm"
      name                = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
      root-device-type    = "ebs"
    }
    owners      = ["099720109477"]
    most_recent = true
  }

  communicator = "ssh"
  ssh_username = "ubuntu"
}

build {
  sources = ["source.amazon-ebs.canada"]

  provisioner "shell" {
    inline = [
      "sudo DEBIAN_FRONTEND=noninteractive apt-get update",
      "sudo DEBIAN_FRONTEND=noninteractive apt-get install -y docker.io",
      "sudo systemctl enable --now docker",
      "sudo docker pull nicholasjackson/fake-service:v0.23.1",
      "sudo docker run -d --name canada-service --restart unless-stopped -p 9004:9004 -e NAME=canada -e LISTEN_ADDR=0.0.0.0:9004 nicholasjackson/fake-service:v0.23.1",
      "sudo snap remove amazon-ssm-agent || true",
      "sudo DEBIAN_FRONTEND=noninteractive apt-get purge -y amazon-ssm-agent || true"
    ]
  }
}
