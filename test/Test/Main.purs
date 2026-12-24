module Test.Main where

import Prelude

import Effect (Effect)
import Effect.Random (random, randomBool, randomInt, randomRange)
import Test.Assert (assert)

main :: Effect Unit
main = do
  r <- random
  assert (r >= 0.0 && r < 1.0)
  n <- randomInt 10 20
  assert (n >= 10 && n <= 20)
  x <- randomRange 5.0 10.0
  assert (x >= 5.0 && x <= 10.0)
  b <- randomBool
  assert (b || not b)
