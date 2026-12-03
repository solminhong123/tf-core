locals {
    namespace = var.namespace
    subnet = {
        Name = "public-a"

        vpc_id = var.vpc.id
    }
}