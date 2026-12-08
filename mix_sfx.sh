#!/usr/bin/env bash
set -euo pipefail
INPUT_MP4="${1:-output.mp4}"
OUTPUT_MP4="${2:-output_with_sfx.mp4}"

ffmpeg -y -i "$INPUT_MP4" -i "sfx/01_alert_pop.wav" -i "sfx/02_pill_tick.wav" -i "sfx/03_whoosh_1.wav" -i "sfx/04_meter_sweep.wav" -i "sfx/05_whoosh_2.wav" -i "sfx/06_card_1.wav" -i "sfx/07_card_2.wav" -i "sfx/08_card_3.wav" -i "sfx/09_whoosh_3.wav" -i "sfx/10_whoosh_4.wav" -i "sfx/11_check_1.wav" -i "sfx/12_check_2.wav" -i "sfx/13_check_3.wav" -i "sfx/14_climax_hit.wav" -i "sfx/15_final_chime.wav" \
  -filter_complex "[0:a]volume=1.0[voice]; [1:a]adelay=150|150,volume=-8dB[s1]; [2:a]adelay=1300|1300,volume=-10dB[s2]; [3:a]adelay=9550|9550,volume=-6dB[s3]; [4:a]adelay=11400|11400,volume=-9dB[s4]; [5:a]adelay=19550|19550,volume=-6dB[s5]; [6:a]adelay=20800|20800,volume=-9dB[s6]; [7:a]adelay=22000|22000,volume=-9dB[s7]; [8:a]adelay=23200|23200,volume=-9dB[s8]; [9:a]adelay=29550|29550,volume=-6dB[s9]; [10:a]adelay=39550|39550,volume=-6dB[s10]; [11:a]adelay=41300|41300,volume=-9dB[s11]; [12:a]adelay=42300|42300,volume=-9dB[s12]; [13:a]adelay=43300|43300,volume=-9dB[s13]; [14:a]adelay=49550|49550,volume=-5dB[s14]; [15:a]adelay=50450|50450,volume=-7dB[s15]; [voice][s1][s2][s3][s4][s5][s6][s7][s8][s9][s10][s11][s12][s13][s14][s15]amix=inputs=16:duration=first:normalize=0[outa]" \
  -map 0:v -map "[outa]" -c:v copy -c:a aac -b:a 192k "$OUTPUT_MP4"
echo "Done: $OUTPUT_MP4"
