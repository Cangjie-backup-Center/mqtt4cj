package mqtt.packet

public class UserProperty {
    var key = ""
	var value = ""

    public init(key: String, value: String) {
        this.key = key
        this.value = value
    }
}