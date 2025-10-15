package mqtt_hybrid

import mqtt4cj.mqttv3.*


let ins: BenchTest_Common = BenchTest_Common()
let counts = [1, 10, 100, 1000, 10000]  
var qos = 0


func main2() {
    var per: MqttClientPersistence = MqttDefaultFilePersistence()
    // ins.getMessage(counts[counts.size -1],qos)
    for (count in counts) {
        ins.benchSub(count, qos,per)
    }
    

    return 0
}

