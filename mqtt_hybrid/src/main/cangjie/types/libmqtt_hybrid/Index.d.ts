export declare class MqttMessage {
    getPayload(): ArrayBuffer
    clearPayload(): void
    setPayload(payload: ArrayBuffer): void
    isRetained(): boolean
    setRetained(retained: boolean): void
    getQos(): number
    setQos(qos: number): void
    toString(): string
    isDuplicate(): boolean
    setId(messageId: number): void
    getId(): number
    constructor ()
}

export declare interface IMqttMessageListener {
    messageArrived: (topic: string, message: MqttMessage | undefined) => void
}

export declare interface MqttPersistable {
    getHeaderBytes: () => ArrayBuffer
    getHeaderLength: () => number
    getHeaderOffset: () => number
    getPayloadBytes: () => ArrayBuffer
    getPayloadLength: () => number
    getPayloadOffset: () => number
}

/**
 * undefined: memory
 * string: file // 沙箱路径
 */
export type MqttClientPersistence = string|undefined

export declare class MqttClient {
    connect(options: MqttConnectOptions): void
    subscribe(topicFilter: string, qos: number, messageListener: IMqttMessageListener|undefined): void
    publish(topic: string, payload: Uint8Array, qos: number, retained: boolean): void
    connect(options: MqttConnectOptions): void
    disconnectForcibly(): void
    constructor (serverURI: string, clientId: string, persistence: MqttClientPersistence)
}

export declare class MqttConnectOptions {
    setMaxInflight(maxInflight: number): void
    constructor ()
}

export declare function testCJ1(): string
