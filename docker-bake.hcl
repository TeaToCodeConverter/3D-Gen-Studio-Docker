group "default" {
  targets = ["comfyui", "3dstudio-dev", "3dstudio-prod"]
}

group "3dstudio" {
  targets = ["3dstudio-dev", "3dstudio-prod"]
}

target "comfyui" {
  context = "./comfyui"
  dockerfile = "Dockerfile"
  tags = ["comfyui:latest"]
}

target "3dstudio-dev" {
  context = "./3dGenStudio"
  dockerfile = "Dockerfile"
  target = "development"  # <--- Tells Bake to stop at the 'AS development' stage
  tags = ["3dstudio:dev"]
}

target "3dstudio-prod" {
  context = "./3dGenStudio"
  dockerfile = "Dockerfile"
  target = "production"   # <--- Tells Bake to build all the way to 'AS production'
  tags = ["3dstudio:prod"]
}