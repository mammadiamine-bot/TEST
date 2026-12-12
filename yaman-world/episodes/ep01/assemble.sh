#!/usr/bin/env bash
# Assemble YAMAN WORLD EP01 (vertical 9:16). Usage: ./assemble.sh
# Inputs: clips/s1.mp4..s6.mp4, audio/score.mp3, ../../assets/brand/logo.png
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build out
W=1080; H=1920; FPS=25

# 1) normalize each clip: scale/crop to 1080x1920, 24fps, keep native SFX audio (or silence)
for i in 1 2 3 4 5 6; do
  f=clips/s$i.mp4
  if ffprobe -v error -select_streams a -show_entries stream=index -of csv=p=0 "$f" | grep -q .; then
    ffmpeg -y -v error -i "$f" -vf "scale=$W:$H:force_original_aspect_ratio=increase,crop=$W:$H,fps=$FPS,setsar=1" \
      -c:v libx264 -crf 16 -preset slow -pix_fmt yuv420p -c:a aac -ar 48000 -ac 2 build/n$i.mp4
  else
    ffmpeg -y -v error -i "$f" -f lavfi -i anullsrc=r=48000:cl=stereo -shortest \
      -vf "scale=$W:$H:force_original_aspect_ratio=increase,crop=$W:$H,fps=$FPS,setsar=1" \
      -c:v libx264 -crf 16 -preset slow -pix_fmt yuv420p -c:a aac build/n$i.mp4
  fi
done

# 2) end card: last frame of s6 blurred + logo + tagline, 3s
ffmpeg -y -v error -sseof -0.1 -i build/n6.mp4 -frames:v 1 build/last.png
ffmpeg -y -v error -loop 1 -t 3 -i build/last.png -loop 1 -t 3 -i ../../assets/brand/logo.png -f lavfi -t 3 -i anullsrc=r=48000:cl=stereo \
  -filter_complex "[0]boxblur=12,eq=brightness=-0.12,fps=$FPS[bg];[1]scale=900:-1,format=rgba,fade=t=in:st=0:d=0.6:alpha=1[lg];[bg][lg]overlay=(W-w)/2:(H-h)/2-180,drawtext=text='The Adventure Continues...':fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf:fontsize=58:fontcolor=white@0.95:x=(w-tw)/2:y=h/2+260:alpha='if(lt(t,0.8),0,min(1,(t-0.8)/0.6))',fade=t=out:st=2.6:d=0.4,format=yuv420p[v]" \
  -map "[v]" -map 2:a -c:v libx264 -crf 16 -pix_fmt yuv420p -c:a aac -ar 48000 -ac 2 build/n7.mp4

# 3) concat with short crossfades
ffmpeg -y -v error $(for i in 1 2 3 4 5 6 7; do echo -n "-i build/n$i.mp4 "; done) -filter_complex "
$(python3 - <<'PY'
import subprocess
d=[float(subprocess.check_output(['ffprobe','-v','error','-show_entries','format=duration','-of','csv=p=0',f'build/n{i}.mp4'])) for i in range(1,8)]
X=0.35; v='[0:v]'; a='[0:a]'; off=0; out=[]
for i in range(1,7):
    off+=d[i-1]-X
    out.append(f"{v}[{i}:v]xfade=transition=fade:duration={X}:offset={off:.3f}[v{i}];")
    out.append(f"{a}[{i}:a]acrossfade=d={X}[a{i}];")
    v=f'[v{i}]'; a=f'[a{i}]'
print(''.join(out)+f"{v}null[vout];{a}anull[aout]")
PY
)" -map "[vout]" -map "[aout]" -c:v libx264 -crf 16 -preset slow -pix_fmt yuv420p -c:a aac build/picture_sfx.mp4

# 4) mix score under SFX, normalize loudness (-14 LUFS for social)
DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 build/picture_sfx.mp4)
ffmpeg -y -v error -i build/picture_sfx.mp4 -i audio/score.mp3 -filter_complex \
  "[1:a]atrim=0:$DUR,afade=t=out:st=$(python3 -c "print($DUR-1.2)"):d=1.2,volume=0.75[m];[0:a]volume=1.0[s];[s][m]amix=inputs=2:duration=first:normalize=0,loudnorm=I=-14:TP=-1.5:LRA=11[a]" \
  -map 0:v -map "[a]" -c:v copy -c:a aac -b:a 256k -movflags +faststart out/YAMAN_WORLD_EP01_vertical.mp4
echo "done: out/YAMAN_WORLD_EP01_vertical.mp4"
