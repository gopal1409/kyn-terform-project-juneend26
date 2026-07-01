variable "vm_size" {
  description = "The size of the virtual machine"
  type        = map(string)
  default     = {
    dev  = "Standard_B1s"
    test = "Standard_F2"
    prod = "Standard_D2s_v3"
  }   
}