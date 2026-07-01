variable "suzuki" {
  description = "type of auto"
  type        = map(string)
  default = {
    "vitara"  = "maruti"
    "wagonr"  = "maruti"
    "bentley" = "luxury"
  }
}