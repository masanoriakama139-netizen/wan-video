# 自分専用の機械のレシピ（Wan 2.2 Remix NSFW 画像から動画・大きい方14B）
# 本体にエロさと速くする部品が焼き込まれている版（v3.0、動き優先）。
# 土台は公式の出来合い（モデルなし）。ここでモデル一式を取り寄せて中に入れる。
FROM runpod/worker-comfyui:5.10.0-base

RUN mkdir -p /comfyui/models/diffusion_models /comfyui/models/unet \
             /comfyui/models/text_encoders /comfyui/models/clip \
             /comfyui/models/vae /comfyui/models/loras /comfyui/models/clip_vision && \
    cd /comfyui/models && \
    ( wget -q -O diffusion_models/wan2.2_remix_nsfw_i2v_high_fp8.safetensors \
        https://huggingface.co/FX-FeiHou/wan2.2-Remix/resolve/main/NSFW/Wan2.2_Remix_NSFW_i2v_14b_high_lighting_fp8_e4m3fn_v3.0.safetensors & \
      wget -q -O diffusion_models/wan2.2_remix_nsfw_i2v_low_fp8.safetensors \
        https://huggingface.co/FX-FeiHou/wan2.2-Remix/resolve/main/NSFW/Wan2.2_Remix_NSFW_i2v_14b_low_lighting_fp8_e4m3fn_v3.0.safetensors & \
      wget -q -O text_encoders/nsfw_wan_umt5-xxl_fp8_scaled.safetensors \
        https://huggingface.co/NSFW-API/NSFW-Wan-UMT5-XXL/resolve/main/nsfw_wan_umt5-xxl_fp8_scaled.safetensors & \
      wget -q -O vae/wan_2.1_vae.safetensors \
        https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/vae/wan_2.1_vae.safetensors & \
      wget -q -O clip_vision/clip_vision_h.safetensors \
        https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/clip_vision/clip_vision_h.safetensors & \
      wait ) && \
    check() { actual=$(stat -c%s "$1"); if [ "$actual" != "$2" ]; then echo "SIZE MISMATCH: $1 expected $2 got $actual"; exit 1; fi; } && \
    check diffusion_models/wan2.2_remix_nsfw_i2v_high_fp8.safetensors 14291272136 && \
    check diffusion_models/wan2.2_remix_nsfw_i2v_low_fp8.safetensors 14291272136 && \
    check text_encoders/nsfw_wan_umt5-xxl_fp8_scaled.safetensors 6735887993 && \
    check vae/wan_2.1_vae.safetensors 253815318 && \
    check clip_vision/clip_vision_h.safetensors 1264219396 && \
    ln diffusion_models/wan2.2_remix_nsfw_i2v_high_fp8.safetensors unet/ && \
    ln diffusion_models/wan2.2_remix_nsfw_i2v_low_fp8.safetensors unet/ && \
    ln text_encoders/nsfw_wan_umt5-xxl_fp8_scaled.safetensors clip/ && \
    ls -lh diffusion_models text_encoders vae clip_vision loras
