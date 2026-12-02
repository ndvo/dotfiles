unit module BidirectionalOp;

sub infix_prefix_meta_operator:<LR>(&op) is export {
  -> $a, $b { (&op($a, $b), &op($b, $a)) }
}

constant &infix_prefix_meta_operator:<⇌>
sub infix_prefix_meta_operator:<⇌> is export &infix_prefix_meta_operator:<LR>;
