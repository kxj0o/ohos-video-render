@Entry
@Component
struct Index {
  private pathStack: NavPathStack = new NavPathStack();

  @Builder
  NavigationTitle() {
    Column() {
      Text($r('app.string.title'))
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
        Button($r('app.string.xcomponent_title'))
          .type(ButtonType.ROUNDED_RECTANGLE)
          .controlSize(ControlSize.NORMAL)
          .fontWeight(FontWeight.Medium)
          .align(Alignment.Center)
          .width('100%')
          .height(40)
          .onClick(() => {
            this.pathStack.pushPathByName('XComponentPlayer', null);
          })

        Button($r('app.string.opengl_title'))
          .type(ButtonType.ROUNDED_RECTANGLE)
          .controlSize(ControlSize.NORMAL)
          .fontWeight(FontWeight.Medium)
          .align(Alignment.Center)
          .width('100%')
          .height(40)
          .onClick(() => {
            this.pathStack.pushPathByName('OpenGLPlayer', null);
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
