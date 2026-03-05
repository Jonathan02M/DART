void main() {
  var A = {1,2,3,4,5};
  var B = {4,5,6,7,8};

  print("União: ${A.union(B)}");
  print("Interseção: ${A.intersection(B)}");
  print("Diferença: ${A.difference(B)}");
  print("Contém 3: ${A.contains(3)}");
}