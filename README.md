# mqtt4cj

<p align="center">
<img alt="" src="https://badg.now.sh/badge/release/v0.0.1?color=green" style="display: inline-block;" />
<img alt="" src="https://badg.now.sh/badge/build/pass?color=green" style="display: inline-block;" />
<img alt="" src="https://badg.now.sh/badge/cjc/v0.29.3?color=green" style="display: inline-block;" />
<img alt="" src="https://badg.now.sh/badge/cjcov/90%25?color=green" style="display: inline-block;" />
<img alt="" src="https://badg.now.sh/badge/project/open?color=green" style="display: inline-block;" />
</p>

### 介绍
MQTT（Message Queuing Telemetry Transport，消息队列遥测传输协议），是一种基于发布/订阅（publish/subscribe）模式的"轻量级"通讯协议，该协议构建于TCP/IP协议上。

### 完成进度
#### 已完成
##### 一. MQTT 3.1
1. connect
2. disconnect
3. subscribe
4. on_unsubscribe
5. on_publish

#### 正在进行
###### 消息重发，自动重连机制
###### MQTT5.0

###### 报文封装与解析
###### 数据解包优化



### 安装教程

下载源码
```
git clone https://gitee.com/HW-PLLab/mqtt4cj.git
```

源码编译
```
cd mqtt4cj
cpm build
```

运行程序
```
cd mqtt4cj
./bin/main 
```

单元测试
```
cpm test test/packet
```

### 使用说明

导入mqtt包
```
import mqtt.*
import mqtt.packet.*
```

创建mqtt客户端

- `host` 主机名
- `port` 端口号
- `clientId` 客户端标识符
- `version` mqtt协议版本
```
    let client = MqttClient("test.mosquitto.org", 1883, "test_client_id", version: MqttVersion.V5)
```

创建连接

- `keepAlive` 保持活跃时间（默认值为60）
```
    client.connect(keepAlive: 100)
```

订阅主题

- `topic` 主题名称
- `qos` 服务质量等级（默认值为1）
```
    client.subscribe("test/cj_sub", qos: 0) 
```

取消订阅

- `topic` 主题名称
- `qos` 服务质量等级（默认值为1）
```
    client.unsubscribe("test/cj_sub", qos: 0) 
```

发布消息

- `topic` 主题名称
- `msg` 消息内容
- `qos` 服务质量等级（默认值为1）
```
    client.publish("test/cj_pub", "hello mqtt4cj pub", qos: 0)
```


断开连接

```
    client.disconnect()
```

### 参与贡献

1.  Fork 本仓库
2.  新建 Feat_xxx 分支
3.  提交代码
4.  新建 Pull Request