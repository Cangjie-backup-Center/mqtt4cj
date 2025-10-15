import { test_file_cache as test_file_Persistence, test_publish, test_subscribe } from './bench';
import { systemDateTime } from '@kit.BasicServicesKit';

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Column() {
      Text(this.message)
        .id('HelloWorld')
        .fontSize($r('app.float.page_text_font_size'))
        .fontWeight(FontWeight.Bold)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
      this.button('test publish', () => {
        test_publish()
      })
      this.button('test file Persistence', () => {
        test_file_Persistence()
      })
      this.button('test subscribe', () => {
        test_subscribe()
      })
    }
    .height('100%')
    .width('100%')
  }

  @Builder
  button(text: string, onclick: (() => void) | undefined) {
    Button(text)
      .height(40)// 高度
      .width('80%')// 宽度
      .type(ButtonType.Capsule)// 圆角
      .fontColor(0xFFFFFFFF)// 文本颜色
      // .backgroundColor(backGroupColor)// 背景颜色
      .margin({ top: 5, bottom: 5 })// 外边距
      .align(Alignment.Center)// 内容对齐方式
      .fontSize(16)// 字体大小
      .onClick(() => {
        this.message = `${text} ${systemDateTime.getTime()}`
        if (onclick) {
          onclick()
        }
      })
  }
}