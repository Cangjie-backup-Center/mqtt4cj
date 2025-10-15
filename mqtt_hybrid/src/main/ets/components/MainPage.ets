import { testCJ1 } from "libmqtt_hybrid.so";

@Component
export struct MainPage {
  @State message: string = 'Hello World';

  build() {
    Row() {
      Column() {
        Text(this.message)
          .fontSize($r('app.float.page_text_font_size'))
          .fontWeight(FontWeight.Bold)
          .onClick(() => {
            this.message = testCJ1();
          })
      }
      .width('100%')
    }
    .height('100%')
  }
}
