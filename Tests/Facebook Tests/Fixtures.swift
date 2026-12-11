import Byte
import IETF_RFC_6750

func text(_ bytes: [Byte]?) -> String {
    String(decoding: (bytes ?? []).map(\.bitPattern), as: UTF8.self)
}

func bearer(_ token: String) throws(IETF.RFC.`6750`.Bearer.Error) -> IETF.RFC.`6750`.Bearer {
    try IETF.RFC.`6750`.Bearer(token: token)
}
