/-- 自前で実装した自然数 -/
inductive MyNat where
  /-- ゼロ -/
  | zero
  /-- 後者関数 -/
  | succ (n : MyNat)

#check MyNat.zero

#check MyNat.succ

#check MyNat.succ .zero

/-- 自前で定義した1 -/
def MyNat.one := MyNat.succ .zero

/-- 自前で定義した2 -/
def MyNat.two := MyNat.succ .one

/-- MyNat同士の足し算 -/
def MyNat.add (m n : MyNat) : MyNat :=
  match n with
  | .zero => m
  | .succ n => MyNat.succ (MyNat.add m n)

def MyNat.add' (m n : MyNat) : MyNat :=
  match n with
  | .zero => m
  | .succ n =>succ (add' m n)

set_option pp.fieldNotation.generalized false

#check MyNat.add .one .one = .two

#reduce MyNat.add .one .one

#reduce MyNat.two

example : MyNat.add .one .one = .two := by
  rfl

example (n : MyNat) : MyNat.add n .zero = n := by
  rfl
