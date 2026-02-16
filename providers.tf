provider "aws" {
  region = "ap-south-1"
  
}
provider "aws" {
  alias =  "hyderabad"
  region = "ap-south-2"
  
}


