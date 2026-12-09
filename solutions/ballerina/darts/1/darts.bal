public function score(float x, float y) returns int {
    float dist = (x.pow(2f) + y.pow(2f)).sqrt();
    
    if dist > 10f {return 0;}
    else if dist > 5f {return 1;}
    else if dist > 1f {return 5;}
    else {return 10;}
}
