import { hilog } from '@kit.PerformanceAnalysisKit';
import player from 'libplayer.so';
import { resourceManager } from '@kit.LocalizationKit';
import { BusinessError } from '@kit.BasicServicesKit';

const DOMAIN = 0x0000;

@Preview
@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  private resourceManager: resourceManager.ResourceManager | undefined;

  aboutToAppear(): void {
    this.resourceManager = this.getUIContext().getHostContext()?.resourceManager;
  }

  build() {
    Column() {
      Column() {
        Row() {
          XComponent({
            id: 'player',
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
        Button('播放')
          .onClick(() => {
            if (this.resourceManager) {
              this.resourceManager.getRawFd('sample.mp4',
                (error: BusinessError, value: resourceManager.RawFileDescriptor) => {
                  if (error != null) {
                    console.error(`callback getRawFd failed error code: ${error.code}, message: ${error.message}.`);
                    return;
                  }
                  let fd = value.fd;
                  let offset = value.offset;
                  let size = value.length;
                  console.log(`value fd:${fd},offset:${offset},size:${size}`)

                  player.playNative(fd, offset, size, () => {
                    console.log('123')
                  })
                });
            }
          })
          .size({
            width: '100%',
          })
      }
      .padding({ left: '16vp', right: '16vp', bottom: '16vp' })
      .width('100%')
      .justifyContent(FlexAlign.End)
    }
    .height('100%')
    .width('100%')
  }
}
