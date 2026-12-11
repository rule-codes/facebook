import Facebook
public import Facebook_Threads

extension Facebook.Threads.Profiles {
    public static func holding(_ profile: Facebook.Threads.Profile) -> Self {
        Self(me: { _ throws(Facebook.Failure) in profile })
    }
}
