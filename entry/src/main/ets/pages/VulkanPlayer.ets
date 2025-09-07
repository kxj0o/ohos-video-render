import player from 'libplayer.so';
import { resourceManager } from '@kit.LocalizationKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { fileIo as fs } from '@kit.CoreFileKit';

@Builder
export function VulkanBuilder() {
  VulkanPlayer();
}

@Component
struct VulkanPlayer {
  aboutToDisappear(): void {
    player.stopNative();
  }

  @State message: string = 'Hello World';
  private resourceManager: resourceManager.ResourceManager | undefined;

  aboutToAppear(): void {
    this.resourceManager = this.getUIContext().getHostContext()?.resourceManager;
    let path = this.getUIContext().getHostContext()?.filesDir + '/rawfile';
    if (!fs.accessSync(path)) {
      fs.mkdirSync(path);
    }
    let buffer = this.getUIContext().getHostContext()?.resourceManager.getRawFileContentSync('shaders/vert.spv');
    let file = fs.openSync(path + '/vert.spv', fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE);
    if (buffer != null) {
      fs.writeSync(file.fd, buffer.buffer);
    }
    buffer = this.getUIContext().getHostContext()?.resourceManager.getRawFileContentSync('shaders/frag.spv');
    file = fs.openSync(path + '/frag.spv', fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE);
    if (buffer != null) {
      fs.writeSync(file.fd, buffer.buffer);
    }
  }

  build() {
    NavDestination() {
      Column() {
        Column() {
          Row() {
            XComponent({
              id: 'Vulkan',
              type: XComponentType.SURFACE,
              libraryname: 'player'
            })
              .height(200)
              .width('100%')
          }
        }
        .width('100%')

        Blank()
        Column() {
          Button($r('app.string.play'))
            .onClick(() => {
              if (this.resourceManager) {
                this.resourceManager.getRawFd('sample.mp4',
                  (error: BusinessError, value: resourceManager.RawFileDescriptor) => {
                    if (error != null) {
                      console.error(`callback getRawFd failed error code: ${error.code}, message: ${error.message}.`);
                      return;
                    }
                    player.playNative(value.fd, value.offset, value.length, 'Vulkan');
                  });
              }
            })
            .size({
              width: '100%',
            })
        }
        .padding({ left: 16, right: 16, bottom: 16 })
        .width('100%')
        .justifyContent(FlexAlign.End)
      }
      .height('100%')
      .width('100%')
    }
  }
}
