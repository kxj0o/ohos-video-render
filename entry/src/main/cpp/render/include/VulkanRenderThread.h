//
// Created on 2025/9/5.
//
// Node APIs are not fully supported. To solve the compilation error of the interface cannot be found,
// please include "napi/native_api.h".

#ifndef VIDEO_RENDER_VULKANRENDERTHREAD_H
#define VIDEO_RENDER_VULKANRENDERTHREAD_H

#include "VulkanRender.h"
#include <thread>
#include <vector>
#include <native_image/native_image.h>
#include <native_window/external_window.h>
#include <native_vsync/native_vsync.h>
#include <vulkan/vulkan.h>
#include <vulkan/vulkan_ohos.h>

namespace NativeXComponentSample {
using VulkanRenderTask = std::function<void(VulkanRender &renderContext)>;
class VulkanRenderThread {
public:
    VulkanRenderThread();
    ~VulkanRenderThread() noexcept;

    // @param window - NativeWindow created by XComponent
    // @param width - NativeWindow width.
    // @param height - NativeWindow height.
    void UpdateNativeWindow(void *window, uint64_t width, uint64_t height);

    // disallow copy and move
    VulkanRenderThread(const VulkanRenderThread &other) = delete;
    void operator=(const VulkanRenderThread &other) = delete;
    VulkanRenderThread(VulkanRenderThread &&other) = delete;
    void operator=(VulkanRenderThread &&other) = delete;

    void PostTask(const VulkanRenderTask &task);
    OHNativeWindow* GetNativeImageWindow();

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
    std::vector<VulkanRenderTask> tasks_ ;

    // RenderContext initialization and cleaning
    bool InitRenderContext();
    void DestroyRenderContext();
    std::unique_ptr<VulkanRender> vulkanRenderContext_;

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
    std::condition_variable nativeImageSurfaceIdCond_;
    uint64_t nativeImageSurfaceId_ = 0;
    OHNativeWindow *nativeImageWindow_ = nullptr;
    std::atomic<int> availableFrameCnt_{0};

    float matrix_[16];
    OHNativeWindowBuffer *lastInBuffer_ = nullptr;
};
} // namespace NativeXComponentSample

#endif //VIDEO_RENDER_VULKANRENDERTHREAD_H
