# 渲染视频数据

### 介绍
本示例适用于视频解码后的视频画面渲染送显，渲染送显的方式包括基于XComponent渲染送显、基于OpenGL渲染送显。本示例提供了视频渲染的多种方案，帮助开发者实现自定义播放器开发，了解视频解码到渲染的全流程。


### 效果图预览
| 首页                                             | 基于XComponent播放页                                        |  
| ------------------------------------------------ |--------------------------------------------------------| 
| <img src='./screenshots/homePage.png' width=320> | <img src='./screenshots/xcomponentPage.png' width=320> |

### 工程结构&模块类型

```
├───entry/src/main/cpp
│   ├───capbilities
│   │   ├───include
│   │   │	├───SampleInfo.h                // 视频样本
│   │   │	├───SampleCallback.h            // 视频回调
│   │   │	├───Demuxer.h                   // 媒体解析
│   │   │	└───VideoDecoder.h              // 视频解码
│   │   ├───src
│   │   │	├───SampleCallback.cpp          // 视频回调
│   │   │	├───Demuxer.cpp                 // 媒体解析
│   │   │	└───VideoDecoder.cpp            // 视频解码
│   ├───drawing
│   │   ├───include
│   │   │	└───SampleBitMap.h              // 纹理绘制
│   │   ├───src
│   │   │	└───SampleBitMap.cpp            // 纹理绘制
│   ├───player
│   │   ├───include
│   │   │	└───Player.h                    // 视频播放
│   │   ├───src
│   │   │	└───Player.cpp                  // 视频播放
│   ├───render
│   │   ├───include
│   │   │	├───OpenGLRender.h              // OpenGL渲染上下文
│   │   │	├───OpenGLRenderThread.h        // OpenGL渲染线程
│   │   │	├───PluginManager.h             // XComponent管理
│   │   │	├───PluginRender.h              // 渲染管理
│   │   │	└───ShaderProgram.h             // 着色器
│   │   ├───src
│   │   │	├───OpenGLRender.h              // OpenGL渲染上下文
│   │   │	├───OpenGLRenderThread.h        // OpenGL渲染线程
│   │   │	├───PluginManager.h             // XComponent管理
│   │   │	├───PluginRender.h              // 渲染管理
│   │   │	└───ShaderProgram.h             // 着色器
├───entry/src/main/ets
│   ├───entryability
│   │   └-──EntryAbility.ets                // 主Ability的生命周期回调内容
│   ├───entrybackupability
│   │   └───EntryBackupAbility.ets          // Ability的生命周期回调内容
│   └───pages
│       ├───OpenGLPlayer.ets                // OpenGL播放页面
│       ├───Index.ets                       // 首页
│       └───XComponentPlayer.ets            // XComponent播放页面
└───entry/src/main/resources                // 资源目录          
```

### 相关权限

不涉及

### 模块依赖

不涉及

### 约束与限制

1.本示例仅支持标准系统上运行，支持设备：华为手机

2.HarmonyOS系统：HarmonyOS 5.0.5 Release及以上。

3.DevEco Studio版本：DevEco Studio 5.0.5 Release及以上。

4.HarmonyOS SDK版本：HarmonyOS 5.0.5 Release SDK及以上。