datatype Light = Red | Amber | Green

function Next(l: Light): Light {
  match l
  case Red => Green
  case Green => Amber
}
