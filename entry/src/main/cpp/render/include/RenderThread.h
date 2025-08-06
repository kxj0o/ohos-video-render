/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#ifndef VULKAN_RENDERTHREAD_H
#define VULKAN_RENDERTHREAD_H

#include <thread>
#include <vector>
#include <native_image/native_image.h>
#include <native_window/external_window.h>
#include <native_vsync/native_vsync.h>
#include <vulkan/vulkan.h>
#include <vulkan/vulkan_ohos.h>
#include "EglRenderContext.h"
#include "VulkanRender.h"

namespace NativeXComponentSample {
using RenderTask = std::function<void(EglRenderContext &renderContext)>;
class RenderThread {
public:
    RenderThread();
    ~RenderThread() noexcept;

    // @param window - NativeWindow created by XComponent
    // @param width - NativeWindow width.
    // @param height - NativeWindow height.
    void UpdateNativeWindow(void *window, uint64_t width, uint64_t height);

    // disallow copy and move
    RenderThread(const RenderThread &other) = delete;
    void operator=(const RenderThread &other) = delete;
    RenderThread(RenderThread &&other) = delete;
    void operator=(RenderThread &&other) = delete;

    void PostTask(const RenderTask &task);

    OHNativeWindow *GetNativeImageWindow() const {
        std::lock_guard<std::mutex> lock(nativeImageSurfaceIdMutex_);
        return nativeImageWindow_;
    }

private:
    void Start();
    void ThreadMainLoop();
    
    std::atomic<bool> running_{false};
    std::thread thread_;
    std::thread::id threadId_;

    // Receive the Vsync signal sent by the system to control the track dyeing rhythm
    bool InitNativeVsync();
    void DestroyNativeVsync();
    OH_NativeVSync *nativeVsync_ = nullptr;
    static void OnVsync(long long timestamp, void *data);
    std::atomic<int> vSyncCnt_{0};
    mutable std::mutex wakeUpMutex_;
    std::condition_variable wakeUpCond_;
    bool wakeup_ = false;
    mutable std::mutex taskMutex_;
    std::vector<RenderTask> tasks_ ;

    // RenderContext initialization and cleaning
    bool InitRenderContext();
    void DestroyRenderContext();
    std::unique_ptr<EglRenderContext> renderContext_;
    std::unique_ptr<VulkanRenderer> vulkanRenderContext_;

    // Creating and cleaning resources in Yiran thread
    bool CreateGLResources();
    void CleanGLResources();
    
    OHNativeWindow *nativeWindow_ = nullptr;
    
    bool CreateNativeImage();
    void DestroyNativeImage();
    void DrawImage();
    static void OnNativeImageFrameAvailable(void *data);
    OH_OnFrameAvailableListener nativeImageFrameAvailableListener_{};
    OH_NativeImage *nativeImage_ = nullptr;
    mutable std::mutex nativeImageSurfaceIdMutex_;
    uint64_t nativeImageSurfaceId_ = 0;
    OHNativeWindow *nativeImageWindow_ = nullptr;
    std::atomic<int> availableFrameCnt_{0};

    float matrix_[16];
    OHNativeWindowBuffer *lastInBuffer_ = nullptr;
};
} // namespace NativeXComponentSample
#endif //VULKAN_RENDERTHREAD_H
