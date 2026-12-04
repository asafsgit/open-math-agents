# A packed tally check on cell 19

Lean checked one actual merge from FrontierNineteenBandRRRR04 at key 1794424518684674. Both child tallies contribute to eight of the same numeric fields. A single natural-number addition of the encoded tallies yields the recorded merged tally after decoding. The [audit](radix-overlap.audit.log) records only the allowed axioms for the decoded equality. The packed integer equality uses no axioms.

A separate 384-row storage comparison compiled data from FrontierNineteenBand10 with the sparse list representation and the 39-bit dense radix representation. The object containing just the packed literals was 1,453,544 bytes, compared with 2,629,944 bytes for the sparse literals. This measures storage of data declarations in one sample. The cost of decoding and checking a full certificate remains to be measured. The existing word codec packs variable-length sparse records and can still be used to represent the inputs.

Run packed_overlap.py with the generated cell-19 bands directory and the output Lean filename to regenerate the theorem. Run packed_layout.py with the generated FrontierNineteenBand10.lean and an existing output directory to regenerate the two size inputs. Compile each with Lean 4.33.1 using the same module root.

## Exporting a smaller proof module

The [module pilot](modular-pilot) hides the actual tally data and proofs while exposing the numeric equality derived from the checked merge. Lean checked that equality from a separate consumer module with the same allowed axioms. The exported object is 9,128 bytes and its private companion is 266,224 bytes. Compile FrontierRadixAddition, FrontierRadixOverlap and TestConsumer in that order with the pilot directory as the module root and on LEAN_PATH. A module cannot directly import one of the legacy research files. Converting the larger replay would require bringing its dependencies into the module system too. The pilot measures an export boundary for one proof. The full replay still needs a memory and venue-limit check.
