public function score(float x, float y) returns int {
    float dist = (x * x + y * y).sqrt();
    
    if dist > 10f {return 0;}
    if dist > 5f {return 1;}
    if dist > 1f {return 5;}
    return 10;
}
