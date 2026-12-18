#############################################################
# DEFAULT AWS PROVIDER
#############################################################

provider "aws" {
  region  = "us-east-1"
  profile = "thuzar-aws-master-account"
}

#############################################################
# VIRGINIA PROVIDER
#############################################################

provider "aws" {
  alias   = "virginia"
  region  = "us-east-1"
  profile = "thuzar-aws-master-account"
}

#############################################################
# OHIO PROVIDER
#############################################################

provider "aws" {
  alias   = "ohio"
  region  = "us-east-2"
  profile = "thuzar-aws-master-account"
}
#############################################################
# CANADA PROVIDER
#############################################################
provider "aws" {
  alias   = "canada"
  region  = "ca-central-1"
  profile = "thuzar-aws-master-account"

}