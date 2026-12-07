"""Check the selection of saved cell-17 routing bins into arithmetic bands."""
from pathlib import Path
import re
import sys

source = Path(sys.argv[1])
ns = 'MO463658.FrontierCounter.Twenty'
options = '''set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 20000000'''
groups = []

for start in range(0, 100, 5):
    name = f'FrontierStage17SavedBins{start:02}'
    groups.append(name)
    blocks = []
    for number in range(start, start+5):
        tag = f'{number:02}'
        path = source / f'FrontierStage17Packet{tag}.lean'
        contents = path.read_text()
        bins = re.search(
            rf'def stage17Bins{tag} : List \(Nat × List Deposit\) := (\[.*?\])\n\ndef stage17Routed{tag}',
            contents, re.S,
        )
        if not bins:
            raise ValueError(f'cannot locate the bins of {path}')
        blocks.append(f'def bins{tag} : List (Nat × List Deposit) := {bins[1]}')
    grouped = ', '.join(f'bins{number:02}' for number in range(start, start+5))
    (source / f'{name}.lean').write_text(
        f'import FrontierSparseRouteCertificate\n\n{options}\n\n'
        f'namespace {ns}.Stage17SavedBins\n\n' +
        '\n\n'.join(blocks) +
        f'\n\ndef group{start:02} : List (List (Nat × List Deposit)) := [{grouped}]'
        f'\n\nend {ns}.Stage17SavedBins\n',
    )

imports = '\n'.join(f'import {name}' for name in groups)
tables = ' ++ '.join(f'group{i:02}' for i in range(0,100,5))
(source / 'FrontierStage17SavedBins.lean').write_text(
    f'{imports}\n\nnamespace {ns}.Stage17SavedBins\n\n'
    f'def tables : List (List (Nat × List Deposit)) := {tables}\n\n'
    'def selected (key : Nat) : List Deposit := tables.flatMap (fun bins => sparseRouteLookup bins key)\n\n'
    f'end {ns}.Stage17SavedBins\n',
)
for start in range(0, 118, 4):
    numbers = range(start, min(start+4,118))
    imports = '\n'.join(f'import FrontierStage17OutputAudit{number:02}' for number in numbers)
    checks = '\n\n'.join(
        f'''theorem band{number:02}_selected :
    selected {number+1} = Stage17OutputAudit.deposits{number:02} := rfl

#print axioms band{number:02}_selected'''
        for number in numbers
    )
    (source / f'FrontierStage17SavedSelection{start:02}.lean').write_text(
        f'import FrontierStage17SavedBins\n{imports}\n\n{options}\n\n'
        f'namespace {ns}.Stage17SavedBins\n\n{checks}\n\n'
        f'end {ns}.Stage17SavedBins\n',
    )

links = []
for start in range(0, 100, 5):
    tag = f'{start:02}'
    link = f'FrontierStage17SavedBinLink{tag}'
    links.append(link)
    (source / f'{link}.lean').write_text(
        f"""import FrontierStage17RouteGroup{tag}
import FrontierStage17SavedBins{tag}

{options}

namespace {ns}

theorem stage17RouteBins{tag} :
    stage17Routes{tag}.map RoutedDepositPacket.bins = Stage17SavedBins.group{tag} := rfl

#print axioms stage17RouteBins{tag}

end {ns}
"""
    )

link_imports = '\n'.join(f'import {link}' for link in links)
group_proof = 'stage17RouteBins00'
for number in range(5, 100, 5):
    group_proof = f'(map_append_eq {group_proof} stage17RouteBins{number:02})'
(source / 'FrontierStage17SavedBinBridge.lean').write_text(
    f"""import FrontierStage17FullRouting
import FrontierStage17SavedBins
import FrontierStage17RouteProjection
{link_imports}

{options}
namespace {ns}

private theorem map_append_eq {{α β : Type}} {{f : α → β}}
    {{a b : List α}} {{as bs : List β}} (ha : a.map f = as) (hb : b.map f = bs) :
    (a ++ b).map f = as ++ bs := by
  rw [List.map_append, ha, hb]

theorem stage17FullRoutes_bins :
    stage17FullRoutes.map RoutedDepositPacket.bins = Stage17SavedBins.tables :=
  {group_proof}

theorem stage17FullRoutes_selected (key : Nat) :
    stage17FullRoutes.flatMap (fun p => sparseRouteLookup p.bins key) =
      Stage17SavedBins.selected key :=
  select_of_route_bins stage17FullRoutes Stage17SavedBins.tables stage17FullRoutes_bins key

#print axioms stage17FullRoutes_selected

end {ns}
"""
)
