# 20s分段 tee复用器 一路保存到本地 /userdata/    一路推流 rtsp://192.168.160.110:8554/live1   需要后台开启 mediamtx  仅视频

ffmpeg \
  -hwaccel rkmpp \
  -hwaccel_output_format drm_prime \
  -f v4l2 \
  -use_wallclock_as_timestamps 1 \  # 使用系统墙钟时间作为时间戳
  -framerate 30 \
  -video_size 3840x2160 \
  -input_format uyvy422 \
  -i /dev/video31 \
  -r 30 \
  -fflags "+autobsf+genpts+discardcorrupt" \  #autobsf:自动插入必要的 bitstream filter | genpts:如果缺 PTS 就生成 | discardcorrupt 丢弃损坏帧
  -c:v h264_rkmpp \
  -b:v 10000k \
  -maxrate 50000k \
  -bufsize 50000k \
  -g 30 \
  -keyint_min 30 \  # 最小关键帧间隔 30
  -force_key_frames "expr:gte(t,n_forced*20)" \  # 强制每 20 秒插入一个关键帧
  -movflags "+frag_keyframe+empty_moov" \        # empty_moov : 启动即写 moov，防止异常掉电文件不可播
  -f tee \  # 使用 tee复用器，一路 RTSP，一路本地分段文件
  -map 0:v \  # 明确指定只映射视频流（tee/segment 必须有）
  "[f=rtsp]rtsp://127.0.0.1:8554/live1|[f=segment:segment_time=20:strftime=1:segment_atclocktime=1:segment_format=mp4]/userdata/camera1_%Y%m%d_%H%M%S.mp4"


{

ffmpeg \
  -hwaccel rkmpp \
  -hwaccel_output_format drm_prime \
  -f v4l2 \
  -use_wallclock_as_timestamps 1 \
  -framerate 30 \
  -video_size 3840x2160 \
  -input_format uyvy422 \
  -i /dev/video31 \
  -r 30 \
  -fflags "+autobsf+genpts+discardcorrupt" \
  -c:v h264_rkmpp \
  -b:v 10000k \
  -maxrate 50000k \
  -bufsize 50000k \
  -g 30 \
  -keyint_min 30 \
  -force_key_frames "expr:gte(t,n_forced*20)" \
  -movflags "+frag_keyframe+empty_moov" \
  -f tee \
  -map 0:v \
  "[f=rtsp]rtsp://127.0.0.1:8554/live1|[f=segment:segment_time=20:strftime=1:segment_atclocktime=1:segment_format=mp4]/userdata/camera1_%Y%m%d_%H%M%S.mp4"

}

ffmpeg \
  -hwaccel rkmpp \
  -hwaccel_output_format drm_prime \
  -f v4l2 \
  -use_wallclock_as_timestamps 1 \
  -framerate 30 \
  -video_size 3840x2160 \
  -input_format uyvy422 \
  -i /dev/video31 \
  -r 30 \
  -c:v h264_rkmpp \
  -b:v 10000k \
  -maxrate 50000k \
  -bufsize 50000k \
  -g 30 \
  -keyint_min 30 \
  -force_key_frames "expr:gte(t,n_forced*20)" \
  -movflags "+frag_keyframe+empty_moov" \
  -f tee \
  -map 0:v \
  "[f=rtsp]rtsp://127.0.0.1:8554/live1|[f=segment:segment_time=20:strftime=1:segment_atclocktime=1:segment_format=mp4]/userdata/camera1_%Y%m%d_%H%M%S.mp4"






ffmpeg \
  -hwaccel rkmpp \
  -hwaccel_output_format drm_prime \
  -f v4l2 \
  -use_wallclock_as_timestamps 1 \
  -thread_queue_size 10240 \
  -framerate 30 \
  -video_size 3840x2160 \
  -input_format uyvy422 \
  -i /dev/video31 \
  -r 30 \
  -fflags "+autobsf+genpts+discardcorrupt" \
  -c:v h264_rkmpp \
  -b:v 10000k \
  -maxrate 50000k \
  -bufsize 50000k \
  -g 30 \
  -keyint_min 30 \
  -force_key_frames "expr:gte(t,n_forced*20)" \
  -movflags "+frag_keyframe+empty_moov" \
  -f tee \
  -map 0:v \
  "[f=rtsp]rtsp://127.0.0.1:8554/live1|[f=segment:segment_time=20:strftime=1:segment_format=mp4]/userdata/camera1_%Y%m%d_%H%M%S.mp4"






# 20s分段 tee复用器 一路保存到本地 /userdata/    一路推流 rtsp://192.168.160.110:8554/live1   需要后台开启 mediamtx  视频+音频

ffmpeg \
  -hwaccel rkmpp \
  -hwaccel_output_format drm_prime \
  -f v4l2 \
  -use_wallclock_as_timestamps 1 \
  -thread_queue_size 10240 \
  -framerate 30 \
  -video_size 1920x1080 \
  -input_format uyvy422 \
  -i /dev/video0 \
  -f alsa \
  -use_wallclock_as_timestamps 1 \
  -sample_rate 48000 \
  -thread_queue_size 16384 \
  -i audio1 \
  -fflags "+autobsf+genpts+discardcorrupt" \
  -af "aresample=async=1000,asetpts=N/SR/TB" \
  -c:v h264_rkmpp \
  -b:v 10000k \
  -maxrate 50000k \
  -bufsize 50000k \
  -g 30 \
  -keyint_min 30 \
  -force_key_frames "expr:gte(t,n_forced*20)" \
  -movflags "+frag_keyframe+empty_moov" \
  -c:a aac \
  -b:a 48k \
  -f tee \
  -map 0:v \
  -map 1:a \
  "[f=rtsp]rtsp://127.0.0.1:8554/live1|[f=segment:segment_time=20:strftime=1:segment_atclocktime=1:segment_format=mp4]/home/linaro/videos/camera1_%Y%m%d_%H%M%S.mp4"

  