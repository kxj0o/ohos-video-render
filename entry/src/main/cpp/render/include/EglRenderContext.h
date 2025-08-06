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

#ifndef VULKAN_EGLRENDERCONTEXT_H
#define VULKAN_EGLRENDERCONTEXT_H

namespace NativeXComponentSample {
class EglRenderContext{
public:
    EglRenderContext();
    ~EglRenderContext() noexcept;
    
    // disallow copy and move
    EglRenderContext(const EglRenderContext &) = delete;
    EglRenderContext &operator=(const EglRenderContext &) = delete;
    void operator==(const EglRenderContext &) = delete;

    EglRenderContext(const EglRenderContext &&) = delete;
    EglRenderContext &operator=(const EglRenderContext &&) = delete;
    void operator==(const EglRenderContext &&) = delete;
};
}

#endif //VULKAN_EGLRENDERCONTEXT_H
