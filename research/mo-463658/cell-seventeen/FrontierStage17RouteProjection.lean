import FrontierRoutedPacketMerge

namespace MO463658.FrontierCounter.Twenty

theorem select_of_route_bins {cuts : List Nat}
    (routes : List (RoutedDepositPacket cuts))
    (tables : List (List (Nat × List Deposit)))
    (equal : routes.map RoutedDepositPacket.bins = tables) (key : Nat) :
    routes.flatMap (fun p => sparseRouteLookup p.bins key) =
      tables.flatMap (fun bins => sparseRouteLookup bins key) := by
  simpa only [List.flatMap_map, Function.comp_def] using
    congrArg (fun (t : List (List (Nat × List Deposit))) =>
      t.flatMap (fun bins => sparseRouteLookup bins key)) equal

#print axioms select_of_route_bins

end MO463658.FrontierCounter.Twenty
