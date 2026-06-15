#!/usr/bin/env bash

# Stop execution if any command fails
set -e

# Define your remote context name
CONTEXT="remote-lxc"

# Define the images to pull and their local output names
# Format: "REMOTE_IMAGE:TAG|LOCAL_FILE_NAME.tar"
IMAGES=(
    "3dstudio:prod|3d-gen-studio-prod.tar"
    "3dstudio:dev|3d-gen-studio-dev.tar"
    "comfyui:latest|3dstuido-comfyui.tar"
)

echo "🚀 Starting high-speed raw image transfer from context: [$CONTEXT]"
echo "--------------------------------------------------------"

for item in "${IMAGES[@]}"; do
    # Split the image name and file name using the pipe delimiter
    IFS="|" read -r IMAGE FILE <<< "$item"
    
    echo "📦 Pulling $IMAGE -> $FILE..."
    
    # 1. Get the uncompressed size of the image from the remote host (in bytes)
    # This size is passed to 'pv' so it can calculate an accurate % progress bar.
    SIZE=$(docker --context "$CONTEXT" image inspect "$IMAGE" --format '{{.Size}}' 2>/dev/null || echo "0")
    
    if [ "$SIZE" -eq "0" ]; then
        echo "❌ Error: Image $IMAGE not found on remote context."
        continue
    fi

    # 2. Stream the raw tar, passing the size constraint to pv for the progress bar
    docker --context "$CONTEXT" save "$IMAGE" | pv -s "$SIZE" > "./$FILE"
    
    echo "✅ Successfully saved ./$FILE"
    echo "--------------------------------------------------------"
done

echo "🎉 All images transferred successfully!"

if [ $? -eq 0 ]; then
    echo "✅ All images transferred successfully!"
    echo "loading them into the local Docker daemon..."
    echo "📥 Unpacking and loading images locally..."
    pv 3d-gen-studio-prod.tar | docker load
    pv 3d-gen-studio-dev.tar | docker load
    pv 3dstuido-comfyui.tar | docker load
    echo "=========================================================="
    echo "🎉 All Docker images loaded successfully!"
    echo "📋 Loaded images:"
    docker image ls | grep -E "3dstudio|comfyui"
    echo "=========================================================="
else
    echo "⚠️ Some images failed to transfer. Please check the logs above."
fi