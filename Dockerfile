# 自分専用の機械のレシピ（Wan 2.2 画像から動画・大きい方14B）
# 土台は公式の出来合い（モデルなし）。ここでモデル一式を取り寄せて中に入れる。
# 置き場所代はかからない。組み立ては30分以内に終わらせる必要があるので並行ダウンロード。
FROM runpod/worker-comfyui:5.10.0-base

RUN mkdir -p /comfyui/models/diffusion_models /comfyui/models/unet \
             /comfyui/models/text_encoders /comfyui/models/clip \
             /comfyui/models/vae /comfyui/models/loras /comfyui/models/clip_vision && \
    cd /comfyui/models && \
    ( wget -q -O diffusion_models/wan2.2_i2v_high_noise_14B_fp8_scaled.safetensors \
        https://huggingface.co/Comfy-Org/Wan_2.2_ComfyUI_Repackaged/resolve/main/split_files/diffusion_models/wan2.2_i2v_high_noise_14B_fp8_scaled.safetensors & \
      wget -q -O diffusion_models/wan2.2_i2v_low_noise_14B_fp8_scaled.safetensors \
        https://huggingface.co/Comfy-Org/Wan_2.2_ComfyUI_Repackaged/resolve/main/split_files/diffusion_models/wan2.2_i2v_low_noise_14B_fp8_scaled.safetensors & \
      wget -q -O text_encoders/umt5_xxl_fp8_e4m3fn_scaled.safetensors \
        https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/text_encoders/umt5_xxl_fp8_e4m3fn_scaled.safetensors & \
      wget -q -O vae/wan_2.1_vae.safetensors \
        https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/vae/wan_2.1_vae.safetensors & \
      wget -q -O clip_vision/clip_vision_h.safetensors \
        https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/clip_vision/clip_vision_h.safetensors & \
      wget -q -O loras/general-nsfw-high-wan.safetensors \
        https://huggingface.co/IRFN/lora/resolve/main/general-nsfw-high-wan.safetensors & \
      wget -q -O loras/general-nsfw-low-wan.safetensors \
        https://huggingface.co/IRFN/lora/resolve/main/general-nsfw-low-wan.safetensors & \
      wget -q -O loras/wan2.2_i2v_lightning_high.safetensors \
        https://huggingface.co/lightx2v/Wan2.2-Lightning/resolve/main/Wan2.2-I2V-A14B-4steps-lora-rank64-Seko-V1/high_noise_model.safetensors & \
      wget -q -O loras/wan2.2_i2v_lightning_low.safetensors \
        https://huggingface.co/lightx2v/Wan2.2-Lightning/resolve/main/Wan2.2-I2V-A14B-4steps-lora-rank64-Seko-V1/low_noise_model.safetensors & \
      wait ) && \
    check() { actual=$(stat -c%s "$1"); if [ "$actual" != "$2" ]; then echo "SIZE MISMATCH: $1 expected $2 got $actual"; exit 1; fi; } && \
    check diffusion_models/wan2.2_i2v_high_noise_14B_fp8_scaled.safetensors 14294742832 && \
    check diffusion_models/wan2.2_i2v_low_noise_14B_fp8_scaled.safetensors 14294742832 && \
    check text_encoders/umt5_xxl_fp8_e4m3fn_scaled.safetensors 6735906897 && \
    check vae/wan_2.1_vae.safetensors 253815318 && \
    check clip_vision/clip_vision_h.safetensors 1264219396 && \
    check loras/general-nsfw-high-wan.safetensors 613516752 && \
    check loras/general-nsfw-low-wan.safetensors 613516752 && \
    check loras/wan2.2_i2v_lightning_high.safetensors 1226977424 && \
    check loras/wan2.2_i2v_lightning_low.safetensors 1226977424 && \
    ln diffusion_models/wan2.2_i2v_high_noise_14B_fp8_scaled.safetensors unet/ && \
    ln diffusion_models/wan2.2_i2v_low_noise_14B_fp8_scaled.safetensors unet/ && \
    ln text_encoders/umt5_xxl_fp8_e4m3fn_scaled.safetensors clip/ && \
    ls -lh diffusion_models text_encoders vae clip_vision loras
