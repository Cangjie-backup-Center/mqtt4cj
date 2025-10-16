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
}

export declare interface IMqttMessageListener {
    messageArrived: (topic: string, message: MqttMessage | undefined) => void
}

export declare class MqttDefaultFilePersistence implements MqttClientPersistence {
    open(clientId: string, serverURI: string): void
    close(): void
    put(key: string, persistable: MqttPersistable): void
    get(key: string): MqttPersistable
    remove(key: string): void
    keys(): Array<string>
    clear(): void
    containsKey(key: string): boolean
    isClosed(): boolean
}
export declare class MemoryPersistence implements MqttClientPersistence {
    open(clientId: string, serverURI: string): void
    close(): void
    put(key: string, persistable: MqttPersistable): void
    get(key: string): MqttPersistable
    remove(key: string): void
    keys(): Array<string>
    clear(): void
    containsKey(key: string): boolean
    isClosed(): boolean
}

export declare interface MqttClientPersistence {
    open: (clientId: string, serverURI: string) => void
    close: () => void
    put: (key: string, persistable: MqttPersistable) => void
    get: (key: string) => MqttPersistable
    remove: (key: string) => void
    keys: () => Array<string>
    clear: () => void
    containsKey: (key: string) => boolean
    isClosed: () => boolean
}

export declare interface MqttPersistable {
    getHeaderBytes: () => ArrayBuffer
    getHeaderLength: () => number
    getHeaderOffset: () => number
    getPayloadBytes: () => ArrayBuffer
    getPayloadLength: () => number
    getPayloadOffset: () => number
}

export declare class MqttClient {
    connect(options: MqttConnectOptions): void
}

export declare class MqttConnectOptions {
    setMaxInflight(maxInflight: number): void
}

export declare interface CustomLib {
    MqttConnectOptions: {new (): MqttConnectOptions}
    MemoryPersistence: {new (): MemoryPersistence}
    MqttDefaultFilePersistence: {new (logDir: string): MqttDefaultFilePersistence}
    MqttClient: {new (serverURI: string, clientId: string, persistence: MqttClientPersistence): MqttClient}
    MqttMessage: {new (): MqttMessage}
}