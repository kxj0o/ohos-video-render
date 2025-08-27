import player from 'libplayer.so';
import { resourceManager } from '@kit.LocalizationKit';
import { BusinessError } from '@kit.BasicServicesKit';

@Builder
export function XComponentBuilder() {
  XComponentPlayer();
}

@Component
struct XComponentPlayer {
  pathStack: NavPathStack = new NavPathStack();
  aboutToDisappear(): void {
    player.stopNative();
  }

  build() {
    NavDestination() {
      Column() {
        Column() {
          Row() {
            XComponent({
              id: 'XComponent',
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
              this.getUIContext().getHostContext()?.resourceManager.getRawFd('sample.mp4',
                (error: BusinessError, value: resourceManager.RawFileDescriptor) => {
                  if (error != null) {
                    return;
                  }
                  player.playNative(value.fd, value.offset, value.length, 'XComponent');
                });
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
    .title($r('app.string.xcomponent_title'))
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack;
    })
  }
}