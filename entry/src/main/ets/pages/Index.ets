@Entry
@Component
struct Index {
  private pathStack: NavPathStack = new NavPathStack();

  @Builder
  NavigationTitle() {
    Column() {
      Text('渲染视频数据')
        .width(328)
        .height(40)
        .margin({ left: '16' })
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
    }.alignItems(HorizontalAlign.Start)
  }

  build() {
    Navigation(this.pathStack) {
      Column({ space: 12 }) {
        Button('基于XComponent渲染视频')
          .type(ButtonType.ROUNDED_RECTANGLE)
          .controlSize(ControlSize.NORMAL)
          .fontColor($r('sys.color.font_emphasize'))
          .backgroundColor($r('sys.color.comp_background_tertiary'))
          .fontWeight(FontWeight.Medium)
          .align(Alignment.Center)
          .width('100%')
          .height(40)
          .onClick(() => {
            this.pathStack.pushPathByName('XComponentPlayer', null);
          })

        Button('基于OpenGL渲染视频')
          .type(ButtonType.ROUNDED_RECTANGLE)
          .controlSize(ControlSize.NORMAL)
          .fontColor($r('sys.color.font_emphasize'))
          .backgroundColor($r('sys.color.comp_background_tertiary'))
          .fontWeight(FontWeight.Medium)
          .align(Alignment.Center)
          .width('100%')
          .height(40)
          .onClick(() => {
            this.pathStack.pushPathByName('OpenGLPlayer', null);
          })

        Button('基于Vulkan渲染视频')
          .type(ButtonType.ROUNDED_RECTANGLE)
          .controlSize(ControlSize.NORMAL)
          .fontColor($r('sys.color.font_emphasize'))
          .backgroundColor($r('sys.color.comp_background_tertiary'))
          .fontWeight(FontWeight.Medium)
          .align(Alignment.Center)
          .width('100%')
          .height(40)
          .onClick(() => {
            this.pathStack.pushPathByName('VulkanPlayer', null);
          })
      }
      .margin({ bottom: 16, left: 12, right: 12 })
      .height('100%')
      .justifyContent(FlexAlign.End)
    }
    .title(this.NavigationTitle())
    .titleMode(NavigationTitleMode.Full)
    .height('100%')
    .width('100%')
  }
}
