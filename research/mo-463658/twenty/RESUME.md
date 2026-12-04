# MO-463658 · Cell 20 replay checkpoint

4 December 2026 · 22:32 Israel. The independent counter matched all 26,144 candidate records, including the live and finished tallies for both blocked patterns. See the [exact comparison](crosscheck.log). The generator input tape has SHA-256 4d4e70352d4edf03c897d4279a968eaa7dd38bd8806909ead5c55612361271d6. The [catalogue IDs](catalogue-offset-18340.txt) preserve the complete sampled page for avoiding repeat screens.

The Lean run checked at least 200 of the 215 destination modules and the first 20 old-band links by this snapshot. It continued past that point. After one later destination check exited without a proof, the driver resumed with two workers and retained the checked outputs. The cell-20 join is checked independently. The final cell-20 replay still needs the completed cell-19 replay and all the cell-20 component links.

The stage driver is in twenty/stage. Run check_step_020.py with the saved literal cell-19 generated root passed as --predecessor-source, or with the exact generated data installed as generated/Step020Data.txt under the work directory. Use --mode packed-leaves to reproduce the split used here. Place that stage directory beside the previously checked FrontierKernelMerge, FrontierKernelLeaf and FrontierWordCodec support sources. The checker carries their Lean artifacts and the predecessor modules through LEAN_PATH. The [earlier research checkpoint](https://chatgpt.com/library?file_id=libfile_fde3_f-a700e209e80c8191bb78232f7b82aa74_0b3a69378f8c819195fbb78b0f1929ce&account_id=personal) has those support files and the cell-19 source generator.

After the candidate is generated, link_bands.py takes the cell-19 bands directory and the cell-20 work directory. It produces 184 common ranges over the 21,696 shared records. Use check_links.py with --skip-root while the preceding replay assembles. Run the final cell-20 root after its predecessor and components are checked.

The [radix pilot](../nineteen/RADIX-PILOT.md) verified a real merge and measured the storage of packed data for one band. It is separate from the proof of the next replay.
