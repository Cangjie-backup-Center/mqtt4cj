package mqtt.packet

public record MqSetData<T> {
    public var isSet: Bool
    public var value: T

    init(value: T) {
        isSet = false
        this.value = value
    }

    init(isSet: Bool, value: T) {
        this.isSet = isSet
        this.value = value
    }
}

