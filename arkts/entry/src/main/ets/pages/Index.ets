import {
  mqtt_publish_qos_0_1,
  mqtt_publish_qos_0_2,
  mqtt_publish_qos_1_1,
  mqtt_publish_qos_1_2,
  mqtt_publish_qos_2_1,
  mqtt_publish_qos_2_2,
  mqtt_subcribe_qos_0,
  mqtt_subcribe_qos_1,
  mqtt_subcribe_qos_2
} from './bench';

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    RelativeContainer() {
      Text(this.message)
        .id('HelloWorld')
        .fontSize(50)
        .fontWeight(FontWeight.Bold)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
      Button("start")
        .onClick(async event => {
          await mqtt_publish_qos_0_1()
          await mqtt_publish_qos_0_2()
          await mqtt_publish_qos_1_1()
          await mqtt_publish_qos_1_2()
          await mqtt_publish_qos_2_1()
          await mqtt_publish_qos_2_2()
          await mqtt_subcribe_qos_0()
          await mqtt_subcribe_qos_1()
          await mqtt_subcribe_qos_2()
        })
    }
    .height('100%')
    .width('100%')
  }
}